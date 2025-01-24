From: "AdrienLemaire" <AdrienLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.google-cloud-documentai: init at 3.1.0
Date: Fri, 24 Jan 2025 21:20:08 +0000
Message-ID: <376392.rc1929241992@nixpkgs.nixlore.dev>
In-Reply-To: <376392.rc1929189391@nixpkgs.nixlore.dev>
References: <376392@nixpkgs.nixlore.dev> <376392.rc1929189391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376392#discussion_r1929241992
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-documentai/default.nix b/pkgs/development/python-modules/google-cloud-documentai/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    pname = "google_cloud_documentai";
> +    inherit version;
> +    # https://pypi.org/project/google-cloud-documentai/3.1.0/#google_cloud_documentai-3.1.0.tar.gz
> +    hash = "sha256-7b156175efe99cc4faafc81beefe4a7867fd54b827ba5ca40c7e8f7d9cd4b525";

Indeed. Thank you.
What command did you run ?
