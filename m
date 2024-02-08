From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: incredible ssh connection spam when using remote builds
Date: Thu, 08 Feb 2024 12:02:40 +0000
Message-ID: <285552.c1933971417@nixpkgs.nixlore.dev>
In-Reply-To: <285552@nixpkgs.nixlore.dev>
References: <285552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285552#issuecomment-1933971417
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed that it opens hundreds of connections for each of the first couple dozen drvs (which obviously takes quite a while) and then quickly copies the remaining drvs and builds with only opening one further connection.
