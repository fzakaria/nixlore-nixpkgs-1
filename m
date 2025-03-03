From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.4 -> 0.5
Date: Mon, 03 Mar 2025 05:24:35 +0000
Message-ID: <385082.rc1976894609@nixpkgs.nixlore.dev>
In-Reply-To: <385082.patch.41bae9cef253@nixpkgs.nixlore.dev>
References: <385082@nixpkgs.nixlore.dev> <385082.patch.41bae9cef253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385082#discussion_r1976894609
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jjui/package.nix b/pkgs/by-name/jj/jjui/package.nix
> @@ -6,26 +6,23 @@
> [...]
> -  '';
> -
>    passthru.updateScript = nix-update-script { };
> 
>    meta = {
>      description = "A TUI for Jujutsu VCS";
>      homepage = "https://github.com/idursun/jjui";
> +    changelog = "https://github.com/<repo>/<package>/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/idursun/jjui/releases/tag/v${version}";
```
