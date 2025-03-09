From: "sanzoghenzo" <sanzoghenzo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rauthy: init
Date: Sun, 09 Mar 2025 21:54:37 +0000
Message-ID: <371091.r2669456718@nixpkgs.nixlore.dev>
In-Reply-To: <371091@nixpkgs.nixlore.dev>
References: <371091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371091#pullrequestreview-2669456718
X-GitHub-Login: sanzoghenzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, I'm really interested in this addition!

I'm offering my 2 cents here, basically I believe that the postgres can be left out in favor of the embedded hiqlite db.
I still have to test this, and I'm not that great at nix packaging, so feel free to ignore my review if I got it wrong :wink:
