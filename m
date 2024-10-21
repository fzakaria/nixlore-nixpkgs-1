From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orange Data Mining getting permission problem in Add-on installation
Date: Mon, 21 Oct 2024 14:52:11 +0000
Message-ID: <350125.c2426917942@nixpkgs.nixlore.dev>
In-Reply-To: <350125@nixpkgs.nixlore.dev>
References: <350125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350125#issuecomment-2426917942
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's inheriting the environment from nix which conflicts with conda. Start fresh, only activate the conda env then try running it again.

Start fresh = open another terminal
