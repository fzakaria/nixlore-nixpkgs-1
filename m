From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arc-browser: package is not codesigned
Date: Fri, 27 Jun 2025 17:47:45 +0000
Message-ID: <396620.c3013914198@nixpkgs.nixlore.dev>
In-Reply-To: <396620@nixpkgs.nixlore.dev>
References: <396620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396620#issuecomment-3013914198
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I think this actually might be solvable. @jaworek, could you build `arc-browser` with `dontFixup = true;` and see if that works?~~

Edit: nvm, it already has it
