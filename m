From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: symlink derper to the out/bin path
Date: Wed, 16 Oct 2024 10:29:19 +0000
Message-ID: <348749.c2416400803@nixpkgs.nixlore.dev>
In-Reply-To: <348749@nixpkgs.nixlore.dev>
References: <348749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348749#issuecomment-2416400803
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your understanding, it's much appreciated.

If you do feel like opening a PR to add a module you can even open it early as a draft and discuss it's development with others who would use derp.
Personally I wouldn't see much use for it but I could take a look once in a while. The tailscale staff can also be very helpful answering questions.

Another easy way to add derper wherever you need it is to refer to `tailscale.derper`/`"${tailscale.derper}/bin/derper" depending on the need
