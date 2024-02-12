From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python3Packages.pyannote-audio: init at 3.1.1 (+16 Dependencies)
Date: Mon, 12 Feb 2024 09:52:16 +0000
Message-ID: <287595.rc1485943721@nixpkgs.nixlore.dev>
In-Reply-To: <287595.patch.c4246b7d1232@nixpkgs.nixlore.dev>
References: <287595@nixpkgs.nixlore.dev> <287595.patch.c4246b7d1232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287595#discussion_r1485943721
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyannote-core/default.nix b/pkgs/development/python-modules/pyannote-core/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  pythonImportsCheck = [ "pyannote.core" ];
> +
> +  meta = with lib; {
> +    description = "Advanced data structures for handling temporal segments with attached labels";
> +    homepage = "https://github.com/pyannote/pyannote-core";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

Empty maintainers.
