From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/spiped: remove broken chmod's from preStart
Date: Fri, 05 Jul 2024 14:34:30 +0000
Message-ID: <324540.c2210988944@nixpkgs.nixlore.dev>
In-Reply-To: <324540@nixpkgs.nixlore.dev>
References: <324540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324540#issuecomment-2210988944
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomfitzhenry i'll also mention [LoadCredential](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#LoadCredential=ID:PATH) as another _option_ here... i think it would work quite well - are you familiar with that?

to be clear - what you currently have is fine, i'm just offering another idea :smile:
