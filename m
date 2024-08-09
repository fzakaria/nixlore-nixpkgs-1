From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] userborn: init at 0.1.0
Date: Fri, 09 Aug 2024 21:04:02 +0000
Message-ID: <332719.rc1712201369@nixpkgs.nixlore.dev>
In-Reply-To: <332719.patch.711d9378355e@nixpkgs.nixlore.dev>
References: <332719@nixpkgs.nixlore.dev> <332719.patch.711d9378355e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332719#discussion_r1712201369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/userborn/package.nix b/pkgs/by-name/us/userborn/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  stripAllList = [ "bin" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/nikstur/userborn";
> +    description = ''
> +      Declaratively bear (manage) Linux users and groups
> +    '';

```suggestion
    description = "Declaratively bear (manage) Linux users and groups";
```
