From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: darwin: link binary to $out/bin
Date: Thu, 21 Mar 2024 17:54:01 +0000
Message-ID: <297751.c2013176287@nixpkgs.nixlore.dev>
In-Reply-To: <297751@nixpkgs.nixlore.dev>
References: <297751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297751#issuecomment-2013176287
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, I don't expect the main executable of a macOS bundle to correctly resolve relative paths when called via a symlink, in which case resource files may not be found. I don't have a good theory to explain this.
