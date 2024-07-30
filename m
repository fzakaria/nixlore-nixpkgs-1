From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gotify-server: support all config options and custom package
Date: Tue, 30 Jul 2024 14:27:30 +0000
Message-ID: <330956.c2258492799@nixpkgs.nixlore.dev>
In-Reply-To: <330956@nixpkgs.nixlore.dev>
References: <330956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330956#issuecomment-2258492799
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also split the commit into atomic changes:

1. Module cleanup
2. Module adoption
3. Add `package` option
4. Add `environment`/`environmentFiles`
