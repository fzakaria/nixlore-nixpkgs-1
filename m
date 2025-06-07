From: "natsukagami" <natsukagami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/peertube: crash on youtubeDL video import
Date: Sat, 07 Jun 2025 00:34:21 +0000
Message-ID: <397475.c2951310768@nixpkgs.nixlore.dev>
In-Reply-To: <397475@nixpkgs.nixlore.dev>
References: <397475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397475#issuecomment-2951310768
X-GitHub-Login: natsukagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's good to post the dump, the top of the stack usually gives a good hint of what kind of operations is causing systemd to kill your process 🤔
