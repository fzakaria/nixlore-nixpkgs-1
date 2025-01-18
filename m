From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `security.acme` requires too strict assertions.
Date: Sat, 18 Jan 2025 09:28:57 +0000
Message-ID: <370825.c2599645510@nixpkgs.nixlore.dev>
In-Reply-To: <370825@nixpkgs.nixlore.dev>
References: <370825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370825#issuecomment-2599645510
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think an extra configuration field like `emailFromEnvironment` is the better option than a magic value for `email.` I can only speak for myself, but I usually do a search on `search.nixos.org` for options. And having a dedicated option enhances discoverability. I am pretty sure I am not the only one that does this :) 

But there is an argument for both. At the end, I would take the most "nix-ified" approach.
