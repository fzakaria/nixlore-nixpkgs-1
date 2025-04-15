From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: relax more deps
Date: Tue, 15 Apr 2025 07:56:00 +0000
Message-ID: <398780.rc2043898942@nixpkgs.nixlore.dev>
In-Reply-To: <398780.rc2043891046@nixpkgs.nixlore.dev>
References: <398780@nixpkgs.nixlore.dev> <398780.rc2043891046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398780#discussion_r2043898942
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -160,8 +160,13 @@ python.pkgs.buildPythonApplication rec {
> [...]
>      "django-allauth"
> +    "django-extensions"
>      "drf-spectacular-sidecar"
> +    "filelock"
> +    "python-dotenv"
> +    "rapidfuzz"
>      # TODO: https://github.com/NixOS/nixpkgs/pull/373099
>      "zxing-cpp"

That's in the next cycle.
