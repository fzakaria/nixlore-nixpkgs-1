From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tenacity: 9.1.2 -> 9.1.4
Date: Wed, 22 Apr 2026 11:46:39 +0000
Message-ID: <403127.c4295885489@nixpkgs.nixlore.dev>
In-Reply-To: <403127@nixpkgs.nixlore.dev>
References: <403127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403127#issuecomment-4295885489
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running `nixpkgs-review` against this PR several times, but with ~20k or so rebuilds, I always ended up hitting something that nuked the entire builder as well as my display server and half of my user session. I think it's beyond the capabilities of the 20-core 128G box I was trying to run on :)

I'll try one more time on darwin, but if that fails I'll have to wait and see if ofborg ever picks this up.
