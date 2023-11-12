From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: 12.16 -> 12.17, 13.12 -> 13.13, 14.9 -> 14.10, 15.4 -> 15.5, 16.0 -> 16.1
Date: Sun, 12 Nov 2023 14:09:12 +0000
Message-ID: <266642.c1807139481@nixpkgs.nixlore.dev>
In-Reply-To: <266642@nixpkgs.nixlore.dev>
References: <266642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266642#issuecomment-1807139481
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Uh, they often won't build. I trusted the checkbox above

I did build/test these changes on `x86_64-darwin` and `x86_64-linux` on top of master; and Ofborg could also build it on staging.
Unfortunately, I didn't notice the JIT variants patches. It should be fixed in https://github.com/NixOS/nixpkgs/pull/267055.
