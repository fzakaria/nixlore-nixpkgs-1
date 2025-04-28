From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cro-mag-rally: 3.0.0 -> 3.0.1
Date: Mon, 28 Apr 2025 05:35:56 +0000
Message-ID: <400344.rc2062916430@nixpkgs.nixlore.dev>
In-Reply-To: <400344.patch.7ded7b5bf051@nixpkgs.nixlore.dev>
References: <400344@nixpkgs.nixlore.dev> <400344.patch.7ded7b5bf051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400344#discussion_r2062916430
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cro-mag-rally/package.nix b/pkgs/by-name/cr/cro-mag-rally/package.nix
> @@ -8,45 +8,48 @@
>    makeWrapper,

I think we should use `makeBinaryWrapper`
