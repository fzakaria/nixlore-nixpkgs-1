From: "foxit64" <foxit64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shoutrrr: init at 0.8.0
Date: Mon, 27 May 2024 10:36:27 +0000
Message-ID: <315038.rc1615863039@nixpkgs.nixlore.dev>
In-Reply-To: <315038.rc1615740535@nixpkgs.nixlore.dev>
References: <315038@nixpkgs.nixlore.dev> <315038.rc1615740535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315038#discussion_r1615863039
X-GitHub-Login: foxit64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/shoutrrr/default.nix b/pkgs/applications/misc/shoutrrr/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-+LDA3Q6OSxHwKYoO5gtNUryB9EbLe2jJtUbLXnA2Lug=";
> +
> +  meta = with lib; {
> +    description = "Notification library for gophers and their furry friends.";
> +    homepage = "https://github.com/containrrr/shoutrrr";
> +    maintainers = with maintainers; [ ];

Sorry, I don't use Nix/NixOS enough for that.
