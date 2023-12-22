From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ovn/ovn-lts: init at 23.09.1/22.03.5, openvswitch*: improve checks
Date: Fri, 22 Dec 2023 23:19:01 +0000
Message-ID: <275850.rc1435386304@nixpkgs.nixlore.dev>
In-Reply-To: <275850.patch.32c6918ba519@nixpkgs.nixlore.dev>
References: <275850@nixpkgs.nixlore.dev> <275850.patch.32c6918ba519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275850#discussion_r1435386304
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/ovn/generic.nix b/pkgs/by-name/ov/ovn/generic.nix
> @@ -0,0 +1,92 @@
> [...]
> +    ${./update.nu} ${updateScriptArgs}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Open Virtual Network";
> +    homepage = "https://github.com/ovn-org/ovn";
> +    changelog = "https://github.com/ovn-org/ovn/blob/${src.rev}/NEWS";
> +    license = licenses.asl20;

```suggestion
    license = licenses.asl20;
    platform = platforms.linux;
```
