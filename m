From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: REAPER: llvm-strip failure
Date: Fri, 24 Jan 2025 09:28:00 +0000
Message-ID: <375962.c2612058052@nixpkgs.nixlore.dev>
In-Reply-To: <375962@nixpkgs.nixlore.dev>
References: <375962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375962#issuecomment-2612058052
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's some new strip behaviour. I'm not sure why it's trying to strip `ico` and `cur` files. It will require debugging.
