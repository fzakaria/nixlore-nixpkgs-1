From: "zimeg" <zimeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gensort: init at 1.5
Date: Sat, 24 Aug 2024 06:25:02 +0000
Message-ID: <333774.rc1729781583@nixpkgs.nixlore.dev>
In-Reply-To: <333774.rc1717356526@nixpkgs.nixlore.dev>
References: <333774@nixpkgs.nixlore.dev> <333774.rc1717356526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333774#discussion_r1729781583
X-GitHub-Login: zimeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gensort/package.nix b/pkgs/by-name/ge/gensort/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      The gensort program can be used to generate input records for the sort
> +      benchmarks presented on www.sortbenchmark.org.
> +
> +      The valsort program can be used to validate the sort output file is
> +      correct.
> +    '';
> +    homepage = "https://www.ordinal.com/gensort.html";
> +    license = licenses.gpl2;

Thank you for catching this 🙏
