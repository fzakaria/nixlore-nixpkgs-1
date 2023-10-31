From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.youtube-chat: init at unstable-2024-06-08
Date: Tue, 31 Oct 2023 17:49:35 +0000
Message-ID: <264578.rc1377973788@nixpkgs.nixlore.dev>
In-Reply-To: <264578@nixpkgs.nixlore.dev>
References: <264578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264578#discussion_r1377973788
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-youtube-chat.nix b/pkgs/applications/video/mpv/scripts/mpv-youtube-chat.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "mpv-youtube-chat";
> +  version = "unstable-2023-08-31";
> +
> +  src = fetchFromGitHub {
> +    owner = "BanchouBoo";
> +    repo = "mpv-youtube-chat";
> +    rev = "90849ac1d03da4d5facda1e03712b6cd57ca364e";
> +    sha256 = "sha256-22rTiUX6gYR7iknKLoKdBLhY8PMtXIIBLnckt52Sf2E=";

```suggestion
    hash = "sha256-22rTiUX6gYR7iknKLoKdBLhY8PMtXIIBLnckt52Sf2E=";
```
