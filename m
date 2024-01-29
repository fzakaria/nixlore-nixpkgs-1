From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Golang: add support for the `gcflags` attribute
Date: Mon, 29 Jan 2024 16:29:52 +0000
Message-ID: <277609.c1915077186@nixpkgs.nixlore.dev>
In-Reply-To: <277609@nixpkgs.nixlore.dev>
References: <277609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277609#issuecomment-1915077186
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be happy if `dontStrip` was honored, and toggled the (builder controlled) use of `-s -w`.

I saved some (horrible) code to remove the `"-s"` and `"-w"` ldflags from almost all Golang packages in Nixpkgs, so if you wish I could take on that part.
