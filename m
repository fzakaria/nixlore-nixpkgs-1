From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpp: init at 10.0.29
Date: Wed, 17 Jan 2024 12:19:49 +0000
Message-ID: <281320.rc1455419529@nixpkgs.nixlore.dev>
In-Reply-To: <281320.rc1455238638@nixpkgs.nixlore.dev>
References: <281320@nixpkgs.nixlore.dev> <281320.rc1455238638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281320#discussion_r1455419529
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dpp/package.nix b/pkgs/by-name/dp/dpp/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = {
> +    description = "Discord C++ Library";
> +    homepage = "https://github.com/brainboxdotcc/DPP";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ xbz ];
> +  };
> +}

@Xbz-24 just as a tip, you can resolve the conversations you have already dealt with, this makes the thread cleaner.
