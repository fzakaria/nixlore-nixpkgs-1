From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow: unbreak cross eval
Date: Fri, 06 Jun 2025 20:04:11 +0000
Message-ID: <414576.rc2132844879@nixpkgs.nixlore.dev>
In-Reply-To: <414576.patch.1e5032d31aa8@nixpkgs.nixlore.dev>
References: <414576@nixpkgs.nixlore.dev> <414576.patch.1e5032d31aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414576#discussion_r2132844879
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
> @@ -22,7 +22,7 @@
>    tcb,
>  }:
>  let

Actually you can delete all this and just unconditionally use `glibc`.

that should work today, but it especially should work after #414573
