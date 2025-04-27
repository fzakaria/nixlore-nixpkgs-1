From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: code-cursor: missing entries to install `cursor` and `code` commands on NixOS
Date: Sun, 27 Apr 2025 20:46:06 +0000
Message-ID: <402342.c2833633351@nixpkgs.nixlore.dev>
In-Reply-To: <402342@nixpkgs.nixlore.dev>
References: <402342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402342#issuecomment-2833633351
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like the best option for your case is to download the Cursor dmg directly and not install it via nix.

I may be able to wrap the `cursor` app in a way that mimics the wrapper script and avoids populating the terminal window. Let me get 0.49.6 out then I can look into this.
