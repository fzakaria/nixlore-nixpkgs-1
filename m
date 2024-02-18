From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfid: init at 0.2.8
Date: Sun, 18 Feb 2024 19:09:02 +0000
Message-ID: <289589.rc1493826940@nixpkgs.nixlore.dev>
In-Reply-To: <289589.patch.8ac914904ebe@nixpkgs.nixlore.dev>
References: <289589@nixpkgs.nixlore.dev> <289589.patch.8ac914904ebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289589#discussion_r1493826940
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfid/package.nix b/pkgs/by-name/pd/pdfid/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  meta = with lib; {
> +    description = "Scan a file to look for certain PDF keywords";
> +    mainProgram = "pdfid";
> +    homepage = "https://blog.didierstevens.com/programs/pdf-tools/";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.unix;
> +    license = with licenses; [ free ];
> +  };

Should be sorted alphabetically. Consistency is key.
