From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.neurokit2: init at 0.2.10 and python312Packages.biosppy: init at 2.2.2
Date: Tue, 07 Jan 2025 19:03:10 +0000
Message-ID: <371449.rc1905920017@nixpkgs.nixlore.dev>
In-Reply-To: <371449.patch.62c7468dbf17@nixpkgs.nixlore.dev>
References: <371449@nixpkgs.nixlore.dev> <371449.patch.62c7468dbf17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371449#discussion_r1905920017
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biosppy/default.nix b/pkgs/development/python-modules/biosppy/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    shortuuid
> +    six
> +    joblib
> +    pywavelets
> +  ];
> +
> +  nativeCheckInputs = [
> +    mock

Without adding pytestCheckHook, unlikely the tests are actually run (also pytestCheckHook helpfully errors in the situation of no tests running)?
