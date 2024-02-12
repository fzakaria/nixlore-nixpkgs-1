From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python3Packages.pyannote-audio: init at 3.1.1 (+16 Dependencies)
Date: Mon, 12 Feb 2024 09:44:53 +0000
Message-ID: <287595.rc1485934677@nixpkgs.nixlore.dev>
In-Reply-To: <287595.patch.59c189f3bb5f@nixpkgs.nixlore.dev>
References: <287595@nixpkgs.nixlore.dev> <287595.patch.59c189f3bb5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287595#discussion_r1485934677
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyannote-audio/default.nix b/pkgs/development/python-modules/pyannote-audio/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  pythonImportsCheck = [ "pyannote.audio" ];
> +
> +  meta = with lib; {
> +    description = "Neural building blocks for speaker diarization: speech activity detection, speaker change detection, overlapped speech detection, speaker embedding";
> +    homepage = "https://github.com/pyannote/pyannote-audio";
> +    changelog = "https://github.com/pyannote/pyannote-audio/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

Empty maintainers.
