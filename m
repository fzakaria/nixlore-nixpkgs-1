From: "dr460nf1r3" <dr460nf1r3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Sat, 07 Sep 2024 09:31:57 +0000
Message-ID: <285941.c2335132037@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2335132037
X-GitHub-Login: dr460nf1r3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The dotnet-sdk hooks take care of most of the nuget configuration now. I plan on making it even easier to add nuget deps to an existing derivation (i.e. replace most of what `make-deps.sh` and `make-deps.nix` are doing), but for now this should work.

This seems to fix the issues I had while building `4.3` as well. Thanks for the update!

Edit: for everyone wanting to run `4.3-stable` easily, we have it available cached in [Chaotic Nyx](https://github.com/chaotic-cx/nyx) :)
