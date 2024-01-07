From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxpaint: 0.9.28 -> 0.9.31, refactor
Date: Sun, 07 Jan 2024 20:06:38 +0000
Message-ID: <278761.c1880157984@nixpkgs.nixlore.dev>
In-Reply-To: <278761@nixpkgs.nixlore.dev>
References: <278761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278761#issuecomment-1880157984
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reviewing the docs on `by-name`, it seems that adding a package called `SDL2_Pango` is fine. So I'm doing it to match other SDL packages (although I don't like it, honestly).
