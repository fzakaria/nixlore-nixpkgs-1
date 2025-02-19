From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whisperx: init at 3.3.2
Date: Wed, 19 Feb 2025 01:39:47 +0000
Message-ID: <383191.rc1960826525@nixpkgs.nixlore.dev>
In-Reply-To: <383191.patch.b33937b00f85@nixpkgs.nixlore.dev>
References: <383191@nixpkgs.nixlore.dev> <383191.patch.b33937b00f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383191#discussion_r1960826525
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whisperx/default.nix b/pkgs/development/python-modules/whisperx/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  doCheck = false;
> +
> +  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ ffmpeg ]}" ];
> +
> +  meta = {
> +    mainProgram = "whisperx";
> +    description = "Automatic Speech Recognition with Word-level Timestamps (& Diarization) ";
> +

```suggestion
  homepage = "https://github.com/m-bain/whisperX";
  changelog = "https://github.com/m-bain/whisperX/releases/tag/v${version}";
```
Please remove useless blank line and add homepage info.
