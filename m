From: "TimvHerpen" <TimvHerpen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-3ds: init at 0.1.3
Date: Tue, 18 Feb 2025 19:34:54 +0000
Message-ID: <367583.c2666757937@nixpkgs.nixlore.dev>
In-Reply-To: <367583@nixpkgs.nixlore.dev>
References: <367583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367583#issuecomment-2666757937
X-GitHub-Login: TimvHerpen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow the following happened on my MBP: 
```
$ nix-env --upgrade
upgrading 'cargo-1.83.0' to 'cargo-3ds-0.1.3'
```
i don't think it's supposed to do this.
Happened using nix-env on aarch64-darwin.
