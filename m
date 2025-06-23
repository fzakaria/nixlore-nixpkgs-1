From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: Disable troublesome 'hardlinks' test
Date: Mon, 23 Jun 2025 13:50:15 +0000
Message-ID: <419096.c2996582854@nixpkgs.nixlore.dev>
In-Reply-To: <419096@nixpkgs.nixlore.dev>
References: <419096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419096#issuecomment-2996582854
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like something related to sandboxing?

Yeah, Buildstream makes heavy usage of sandboxing. It might be related to a recent Buildbox bump on Nixpkgs...
