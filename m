From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meg: init at 0.3.0
Date: Thu, 08 Feb 2024 14:12:27 +0000
Message-ID: <284885.rc1483036390@nixpkgs.nixlore.dev>
In-Reply-To: <284885.patch.e69cc136ec65@nixpkgs.nixlore.dev>
References: <284885@nixpkgs.nixlore.dev> <284885.patch.e69cc136ec65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284885#discussion_r1483036390
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meg/package.nix b/pkgs/by-name/me/meg/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/tomnomnom/meg";
> +    description = "Fetch many paths for many hosts without flooding hosts";
> +    mainProgram = "meg";
> +    maintainers = with maintainers; [ averagebit ];
> +    platforms = platforms.unix;

I think it should default to `go` meta platforms - i mean delete that line
