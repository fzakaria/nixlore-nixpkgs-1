From: "calebegg" <calebegg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zed-editor`: when JSON LSP is not included `PATH` by default, leading to more difficult configuration
Date: Sat, 06 Sep 2025 14:46:08 +0000
Message-ID: <421750.c3262324232@nixpkgs.nixlore.dev>
In-Reply-To: <421750@nixpkgs.nixlore.dev>
References: <421750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421750#issuecomment-3262324232
X-GitHub-Login: calebegg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the dupe: this also affects the built-in package-version-server language server, which has to be installed separately or else you get errors in the language server settings even for projects that don't use package.json files.

I'm actually wondering though -- I did *not* have any issues with the JSON LSP when I installed zed (just a few days ago). Is it possible that the original issue here is no longer an issue? I get autocomplete and property descriptions and all that jazz on my settings.json.
