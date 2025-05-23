From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-font-patcher: update patches for 3.4.0
Date: Fri, 23 May 2025 21:06:42 +0000
Message-ID: <410263.c2905820180@nixpkgs.nixlore.dev>
In-Reply-To: <410263@nixpkgs.nixlore.dev>
References: <410263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410263#issuecomment-2905820180
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks -- I have no idea how it slipped through before, although I think that might be due to the hash issue I also had

I think I got bit by the fact that fixed-output derivations don't care about the actual config if the provided name and hash are the same, so I was actually running the tests with the old source
