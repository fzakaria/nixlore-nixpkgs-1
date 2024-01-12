From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttyplot: 1.5.1 -> 1.5.2
Date: Fri, 12 Jan 2024 22:29:40 +0000
Message-ID: <273218.c1890065356@nixpkgs.nixlore.dev>
In-Reply-To: <273218@nixpkgs.nixlore.dev>
References: <273218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273218#issuecomment-1890065356
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hartwork here you go: https://github.com/NixOS/nixpkgs/pull/280602 do you want to test it? if you have flakes enabled it should just be `nix run nixpkgs#nixpkgs-review pr 280602` inside a nixpkgs clone. then you are dropped in a shell where the new ttyplot should just be available
