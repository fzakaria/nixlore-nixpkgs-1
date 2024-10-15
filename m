From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vmware-workstation: 17.5.2 -> 17.6.1
Date: Tue, 15 Oct 2024 20:20:50 +0000
Message-ID: <343028.c2414930107@nixpkgs.nixlore.dev>
In-Reply-To: <343028@nixpkgs.nixlore.dev>
References: <343028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343028#issuecomment-2414930107
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Getting rid of some more of the shipped libraries also seems worthwhile

I tried doing that, but it's mostly ancient ABI-incompatible GTK libraries that we would have to write new derivations for, I don't think it's worth the trouble.
