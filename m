From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python3Packages.pyannote-audio: init at 3.1.1 (+16 Dependencies)
Date: Mon, 12 Feb 2024 09:54:53 +0000
Message-ID: <287595.rc1485946834@nixpkgs.nixlore.dev>
In-Reply-To: <287595.patch.b0731ea97f36@nixpkgs.nixlore.dev>
References: <287595@nixpkgs.nixlore.dev> <287595.patch.b0731ea97f36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287595#discussion_r1485946834
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyannote-metrics/default.nix b/pkgs/development/python-modules/pyannote-metrics/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  pythonImportsCheck = [ "pyannote.metrics" ];
> +
> +  meta = with lib; {
> +    description = "A toolkit for reproducible evaluation, diagnostic, and error analysis of speaker diarization systems";
> +    homepage = "https://github.com/pyannote/pyannote-metrics";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

Empty maintainers.
