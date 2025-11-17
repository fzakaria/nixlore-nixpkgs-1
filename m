From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship-sf64: init at 2.0.0
Date: Mon, 17 Nov 2025 22:43:53 +0000
Message-ID: <395865.rc2535733829@nixpkgs.nixlore.dev>
In-Reply-To: <395865.rc2535359968@nixpkgs.nixlore.dev>
References: <395865@nixpkgs.nixlore.dev> <395865.rc2535359968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395865#discussion_r2535733829
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starship-sf64/package.nix b/pkgs/by-name/st/starship-sf64/package.nix
> @@ -0,0 +1,268 @@
> [...]
> +      };
> +      spdlog_src = fetchFromGitHub {
> +        owner = "gabime";
> +        repo = "spdlog";
> +        rev = "7e635fca68d014934b4af8a1cf874f63989352b7";
> +        hash = "sha256-cxTaOuLXHRU8xMz9gluYz0a93O0ez2xOxbloyc1m1ns=";
> +      };
> +      yaml-cpp_src = fetchFromGitHub {

These games tend to have specific deps. It fails with our spdlog, but builds ok now with our yaml-cpp, which I've updated.
