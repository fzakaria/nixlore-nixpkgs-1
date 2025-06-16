From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] converged-security-suite: init at 2.8.1
Date: Mon, 16 Jun 2025 02:03:10 +0000
Message-ID: <417069.rc2148928384@nixpkgs.nixlore.dev>
In-Reply-To: <417069.rc2148908414@nixpkgs.nixlore.dev>
References: <417069@nixpkgs.nixlore.dev> <417069.rc2148908414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417069#discussion_r2148928384
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/converged-security-suite/package.nix b/pkgs/by-name/co/converged-security-suite/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  doCheck = false;

Enabled tests.
