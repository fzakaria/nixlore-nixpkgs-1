From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.neurokit2: init at 0.2.10 and python312Packages.biosppy: init at 2.2.2
Date: Wed, 08 Jan 2025 00:53:05 +0000
Message-ID: <371449.rc1906200671@nixpkgs.nixlore.dev>
In-Reply-To: <371449.rc1904710985@nixpkgs.nixlore.dev>
References: <371449@nixpkgs.nixlore.dev> <371449.rc1904710985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371449#discussion_r1906200671
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biosppy/default.nix b/pkgs/development/python-modules/biosppy/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    numpy
> +    scikit-learn
> +    scipy
> +    shortuuid
> +    six
> +    joblib
> +    pywavelets
> +    mock

Ah, looks like they use it for plotting so it can't be removed with pythonRemoveDeps or similar.
