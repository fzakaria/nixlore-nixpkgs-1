From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uptime-kuma: attempt to write a readonly database
Date: Mon, 09 Dec 2024 17:58:52 +0000
Message-ID: <363663.c2528929225@nixpkgs.nixlore.dev>
In-Reply-To: <363663@nixpkgs.nixlore.dev>
References: <363663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363663#issuecomment-2528929225
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you override the derivation one way or another ? There is a patch that fix this. As far as I can tell (by running the NixOS test), master is not affected by this.
