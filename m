From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-epp: init at 1.2.1
Date: Mon, 27 Nov 2023 16:23:54 +0000
Message-ID: <261378.rc1406423237@nixpkgs.nixlore.dev>
In-Reply-To: <261378.patch.f8e9bffcfebc@nixpkgs.nixlore.dev>
References: <261378@nixpkgs.nixlore.dev> <261378.patch.f8e9bffcfebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261378#discussion_r1406423237
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-epp/package.nix b/pkgs/by-name/au/auto-epp/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    mainProgram = "auto-epp";
> +    homepage = "https://github.com/jothi-prasath/auto-epp";
> +    description =
> +      "Auto-epp for amd processors when amd_pstate=active";

```suggestion
    description = "Auto-epp (energy performance preference) for AMD processors when amd_pstate=active";
```
