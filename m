From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openobserve: 0.7.2 -> 0.8.1
Date: Sat, 17 Feb 2024 12:46:24 +0000
Message-ID: <289522.c1950080848@nixpkgs.nixlore.dev>
In-Reply-To: <289522@nixpkgs.nixlore.dev>
References: <289522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289522#issuecomment-1950080848
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's uncanny, I was just about to do an update myself.
https://github.com/NixOS/nixpkgs/pull/289526/files
in general this looks good except for one problem that I ran into
I needed this in env for the ui part
`      NODE_OPTIONS="--max-old-space-size=8192";`
so right after line 41.
