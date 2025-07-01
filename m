From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Tue, 01 Jul 2025 16:19:46 +0000
Message-ID: <419604.c3024713555@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3024713555
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Converting to an npm package could be a more stable solution for now. I’m not very experienced with JavaScript, so I’m not sure how to accomplish that.

I found bun install --yarn which gets us a yarn.lock, can't find something to convert to package-lock directly. (tho could convert to yarn then to package-lock, lmao)

Don't know if yarn is easier to build w/ nixpkgs.
