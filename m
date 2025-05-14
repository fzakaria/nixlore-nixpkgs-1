From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: preserve runtime directory
Date: Wed, 14 May 2025 18:46:48 +0000
Message-ID: <407068.c2881200945@nixpkgs.nixlore.dev>
In-Reply-To: <407068@nixpkgs.nixlore.dev>
References: <407068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407068#issuecomment-2881200945
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that multiple services just aren't supposed to use the same RuntimeDirectory.  We can't change the paths now without it being a breaking change, though…

The man page suggests using tmpfiles if you have more complex needs than RuntimeDirectory — maybe that's the thing to do here.
