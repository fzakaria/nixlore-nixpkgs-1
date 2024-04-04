From: "nokazn" <nokazn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proto: init at 0.32.2
Date: Thu, 04 Apr 2024 15:20:23 +0000
Message-ID: <301492.rc1551891607@nixpkgs.nixlore.dev>
In-Reply-To: <301492.rc1551396853@nixpkgs.nixlore.dev>
References: <301492@nixpkgs.nixlore.dev> <301492.rc1551396853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301492#discussion_r1551891607
X-GitHub-Login: nokazn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proto/package.nix b/pkgs/by-name/pr/proto/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "proto";
> +  version = "0.32.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "moonrepo";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-dWDHAfLg55fqPx3ZhDkA4PqoYgcJAUX43BrX43woLII=";

@msanft 
Updated to correct hashes of the revision and Cargo.lock in https://github.com/NixOS/nixpkgs/pull/301492/commits/33faeb8faf5c8a3882c3151cbf1976c927a67ec4.
Sorry, it was of a invalid revision. I don't know why but didn't cause mismatch errors in my side at that time. :(
