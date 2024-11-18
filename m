From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.youtube-chat: init at unstable-2024-06-08
Date: Mon, 18 Nov 2024 23:11:44 +0000
Message-ID: <264578.rc1847404219@nixpkgs.nixlore.dev>
In-Reply-To: <264578@nixpkgs.nixlore.dev>
References: <264578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264578#discussion_r1847404219
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-youtube-chat.nix b/pkgs/applications/video/mpv/scripts/mpv-youtube-chat.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "BanchouBoo";
> +    repo = "mpv-youtube-chat";
> +    rev = "4b8d6d5d3ace40d467bc0ed75f3af2a1aefce161";
> +    hash = "sha256-uZC7iDYqLUuXnqSLke4j6rLoufc/vFTE6Ehnpu//dxY=";
> +  };
> +
> +  scriptName = "youtube-chat";
> +  scriptPath = ".";

```suggestion
  scriptPath = "youtube-chat";
```

otherwise it errors at runtime `Cannot find main.* for any supported scripting backend in: /nix/store/77kan7dhygd8msbf63kaqfwb7d2axi94-mpv-youtube-chat-unstable-2024-06-08/share/mpv/scripts/.`
