From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.smart-copy-paste-2: init at 0-unstable-2023-11-25
Date: Sun, 20 Oct 2024 10:35:01 +0000
Message-ID: <311388.rc1807766371@nixpkgs.nixlore.dev>
In-Reply-To: <311388.patch.9405feaad98e@nixpkgs.nixlore.dev>
References: <311388@nixpkgs.nixlore.dev> <311388.patch.9405feaad98e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311388#discussion_r1807766371
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/smart-copy-paste-2.nix b/pkgs/applications/video/mpv/scripts/smart-copy-paste-2.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Eisa01";
> +    repo = "mpv-scripts";
> +    rev = "48d68283cea47ff8e904decc9003b3abc3e2123e";
> +    hash = "sha256-95CAKjBRELX2f7oWSHFWJnI0mikAoxhfUphe9k51Qf4=";
> +  };
> +
> +  patchPhase = ''

```suggestion
  prePatch = ''
```
or postPatch. Otherwise you have to include runHook prePatch/postPatch
