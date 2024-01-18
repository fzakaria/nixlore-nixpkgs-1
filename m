From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: add lib to repl to make debugging even easier
Date: Thu, 18 Jan 2024 16:25:18 +0000
Message-ID: <279170.c1898808780@nixpkgs.nixlore.dev>
In-Reply-To: <279170@nixpkgs.nixlore.dev>
References: <279170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279170#issuecomment-1898808780
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build nixos-rebuild
@ofborg build nixos-rebuild.tests
@ofborg build nixos-rebuild.tests.repl
