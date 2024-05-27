From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: fix build on native FreeBSD
Date: Mon, 27 May 2024 15:04:55 +0000
Message-ID: <311767.c2133661935@nixpkgs.nixlore.dev>
In-Reply-To: <311767@nixpkgs.nixlore.dev>
References: <311767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311767#issuecomment-2133661935
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is "eval" error is spurious. The error is, after all, nothing in the code, but just the daemon socket going away.
