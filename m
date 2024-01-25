From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tensorflowWithCuda
Date: Thu, 25 Jan 2024 00:45:03 +0000
Message-ID: <281364.c1909161297@nixpkgs.nixlore.dev>
In-Reply-To: <281364@nixpkgs.nixlore.dev>
References: <281364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281364#issuecomment-1909161297
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to check `dmesg`: `killed` is often an indicator of simply running out of memory. The package builds fine for me. It doesn't appear to be working correctly, but that's a different issue.. :sweat_smile:
