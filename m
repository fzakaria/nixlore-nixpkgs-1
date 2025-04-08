From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reddit-tui: init at 0.3.4
Date: Tue, 08 Apr 2025 17:20:07 +0000
Message-ID: <397162.rc2033695535@nixpkgs.nixlore.dev>
In-Reply-To: <397162.patch.28b8f26febb8@nixpkgs.nixlore.dev>
References: <397162@nixpkgs.nixlore.dev> <397162.patch.28b8f26febb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397162#discussion_r2033695535
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reddit-tui/package.nix b/pkgs/by-name/re/reddit-tui/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  vendorHash = "sha256-H2ukIIi30b8kGOjESXJGv/VW5pPgfxG2c3H6S4jRAA4=";
> +  doCheck = false;
> +
> +  passthru.updateScript = nix-update-script { };
> +  passthru.tests = callPackage ./test.nix { };
> +
> +  meta = {
> +    changelog = "https://github.com/tonymajestro/reddit-tui/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/tonymajestro/reddit-tui/releases/tag/${src.tag}";
```
