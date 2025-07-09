From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs should do something to stop line endings being converted to CRLF
Date: Wed, 09 Jul 2025 14:36:28 +0000
Message-ID: <423762.c3052913335@nixpkgs.nixlore.dev>
In-Reply-To: <423762@nixpkgs.nixlore.dev>
References: <423762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423762#issuecomment-3052913335
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checking one file would be good enough

Edit: Just to spell it out, I'm thinking we do one `builtins.readFile` and check it against a string, and if it doesn't match error out. That's it.
