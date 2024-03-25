From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myanon: init at 0.5
Date: Mon, 25 Mar 2024 12:15:36 +0000
Message-ID: <298449.rc1537493244@nixpkgs.nixlore.dev>
In-Reply-To: <298449.patch.feb95b45f0f8@nixpkgs.nixlore.dev>
References: <298449@nixpkgs.nixlore.dev> <298449.patch.feb95b45f0f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298449#discussion_r1537493244
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/myanon/package.nix b/pkgs/by-name/my/myanon/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Myanon is a mysqldump anonymizer, reading a dump from stdin, and producing on the fly an anonymized version to stdout.";
> +    mainProgram = "myanon";
> +    homepage = "https://ppomes.github.io/myanon/";
> +    platforms = platforms.unix;
> +    license = licenses.bsd3;
> +  };

In my version I sorted the meta attributes, maybe it would be nice to keep them sorted.
