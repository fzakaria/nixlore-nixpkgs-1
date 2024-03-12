From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbpoll: init at 1.5
Date: Tue, 12 Mar 2024 20:59:30 +0000
Message-ID: <295281.rc1522105913@nixpkgs.nixlore.dev>
In-Reply-To: <295281.patch.81401567b710@nixpkgs.nixlore.dev>
References: <295281@nixpkgs.nixlore.dev> <295281.patch.81401567b710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295281#discussion_r1522105913
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mb/mbpoll/package.nix b/pkgs/by-name/mb/mbpoll/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "sha256-rHjLDgfKtpREemttWt0pr7VtBjwZCSplUR4OWNBVW0c=";
> +  };
> +
> +  buildInputs = [ libmodbus ];
> +  nativeBuildInputs = [ cmake pkg-config ];
> +
> +  meta = with lib; {
> +    description = "command line utility to communicate with ModBus slave (RTU or TCP)";

```suggestion
    description = "Command line utility to communicate with ModBus slave (RTU or TCP)";
```
