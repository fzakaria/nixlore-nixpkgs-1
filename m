From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.smartskip: init at 0-unstable-2023-11-25
Date: Sun, 27 Oct 2024 15:50:59 +0000
Message-ID: <346294.rc1818128863@nixpkgs.nixlore.dev>
In-Reply-To: <346294.patch.5dbb64eb043f@nixpkgs.nixlore.dev>
References: <346294@nixpkgs.nixlore.dev> <346294.patch.5dbb64eb043f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346294#discussion_r1818128863
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/smartskip.nix b/pkgs/applications/video/mpv/scripts/smartskip.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "sha256-95CAKjBRELX2f7oWSHFWJnI0mikAoxhfUphe9k51Qf4=";
> +  };
> +  passthru.scriptName = "SmartSkip.lua";
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    description = "Automatically or manually skip opening, intro, outro, and preview, like never before. Jump to next file, previous file, and save your chapter changes!";

```suggestion
    description = "Automatically or manually skip opening, intro, outro, and preview";
```
