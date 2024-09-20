From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecapture: init at 0.8.6
Date: Fri, 20 Sep 2024 09:33:34 +0000
Message-ID: <343001.rc1768294120@nixpkgs.nixlore.dev>
In-Reply-To: <343001.rc1768163660@nixpkgs.nixlore.dev>
References: <343001@nixpkgs.nixlore.dev> <343001.rc1768163660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343001#discussion_r1768294120
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecapture/package.nix b/pkgs/by-name/ec/ecapture/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +
> +  ldflags = [
> +    "-extldflags -static"
> +  ];
> +
> +  CGO_LDFLAGS = "-lpcap -static";
> +
> +  doCheck = false;

can you leave a short comment with exact build error, and if possible, look for upstream related issues ?
