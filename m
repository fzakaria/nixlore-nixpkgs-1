From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: chicken-posix-extras from ugarit
Date: Tue, 21 Jan 2025 19:16:41 +0000
Message-ID: <373347.c2605545813@nixpkgs.nixlore.dev>
In-Reply-To: <373347@nixpkgs.nixlore.dev>
References: <373347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373347#issuecomment-2605545813
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `chicken` package itself builds fine. It seems like you are building a specifc egg and with chicken 4.
All managed chicken 4 eggs also build fine https://hydra.nixos.org/eval/1811180?filter=chickenPackages_4&compare=1811142&full= . Can you give more information to reproduce your error?
