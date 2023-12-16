From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] decent-sampler: init at 1.9.4
Date: Sat, 16 Dec 2023 07:58:07 +0000
Message-ID: <273059.rc1428732964@nixpkgs.nixlore.dev>
In-Reply-To: <273059.rc1427922315@nixpkgs.nixlore.dev>
References: <273059@nixpkgs.nixlore.dev> <273059.rc1427922315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273059#discussion_r1428732964
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  decent-sampler = stdenv.mkDerivation {
> +    inherit pname version;
> +
> +    src = fetchzip {
> +      # dropbox link: https://www.dropbox.com/sh/dwyry6xpy5uut07/AABBJ84bjTTSQWzXGG5TOQpfa\
> +
> +      url = "https://archive.org/download/decent-sampler-linux-static-download-mirror/Decent_Sampler-${version}-Linux-Static-x86_64.tar.gz";
> +      sha256 = "sha256-O/0R70tZOmSGgth6nzt4zPiJr1P8890uzk8PiQGnC6M=";

thanks guys, I just realized that I built it for version 1.9.8 first from dropbox, but then changed to archive.org for better reliability but forgot to reset the hash.
And i just watch this video explaining why nix didn't warn me about this: https://www.youtube.com/watch?v=_jl0KgOLjMA
