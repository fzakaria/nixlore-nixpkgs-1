From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: chicken-posix-extras from ugarit
Date: Sat, 25 Jan 2025 23:16:30 +0000
Message-ID: <373347.c2614131549@nixpkgs.nixlore.dev>
In-Reply-To: <373347@nixpkgs.nixlore.dev>
References: <373347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373347#issuecomment-2614131549
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you building a private derivation? The `posix-extras` egg has not been packaged for chicken 4. Can you post the derivation?
