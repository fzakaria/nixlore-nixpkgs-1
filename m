From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.sponsorblock-minimal: init at unstable-2023-08-20
Date: Mon, 11 Dec 2023 11:08:26 +0000
Message-ID: <273387.rc1422311780@nixpkgs.nixlore.dev>
In-Reply-To: <273387.patch.a8ecd7a07a37@nixpkgs.nixlore.dev>
References: <273387@nixpkgs.nixlore.dev> <273387.patch.a8ecd7a07a37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273387#discussion_r1422311780
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix b/pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix
> @@ -0,0 +1,33 @@
> [...]
> +  scriptPath = "sponsorblock_minimal.lua";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "jouni";
> +    repo = "mpv_sponsorblock_minimal";
> +    rev = "ca2844b8cf7674bfccd282d389a50427742251d3";
> +    sha256 = "sha256-28HWZ6nOhKiE+5Ya1N3Vscd8aeH9OKS0t72e/xPfFQQ=";

```suggestion
    hash = "sha256-28HWZ6nOhKiE+5Ya1N3Vscd8aeH9OKS0t72e/xPfFQQ=";
```
