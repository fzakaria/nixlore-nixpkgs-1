From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: install the vim plugin
Date: Wed, 01 May 2024 21:31:02 +0000
Message-ID: <308348.rc1586851380@nixpkgs.nixlore.dev>
In-Reply-To: <308348.patch.590bccee5de1@nixpkgs.nixlore.dev>
References: <308348@nixpkgs.nixlore.dev> <308348.patch.590bccee5de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308348#discussion_r1586851380
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
> @@ -6,12 +6,14 @@
>  , pythonPackages
>  , emacs
>  , ruby
> +, rubyPackages

You can use `ruby.gems` instead, which would be a bit niter.
