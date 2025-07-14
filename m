From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvr-scan: init at 1.8.2
Date: Mon, 14 Jul 2025 21:56:07 +0000
Message-ID: <401564.rc2205897769@nixpkgs.nixlore.dev>
In-Reply-To: <401564.patch.90c987c15c1a@nixpkgs.nixlore.dev>
References: <401564@nixpkgs.nixlore.dev> <401564.patch.90c987c15c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401564#discussion_r2205897769
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dv/dvr-scan/package.nix b/pkgs/by-name/dv/dvr-scan/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    description = "Find and extract motion events in videos";
> +    longDescription = ''
> +      Command-line application that automatically detects motion events in video files (e.g. security camera footage). DVR-Scan looks for areas in footage containing motion, and saves each event to a separate video clip. DVR-Scan is free and open-source software, and works on Windows, Linux, and Mac.
> +    '';
> +    homepage = "http://www.dvr-scan.com";
> +    changelog = "https://github.com/Breakthrough/DVR-Scan/releases/tag/v${version}-release";
> +    mainProgram = "dvr-scan";
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

```suggestion
```
this is not needed https://ryantm.github.io/nixpkgs/stdenv/meta/#sec-meta-sourceProvenance
