From: "jonboh" <jonboh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opcua-commander: init at 0.37.0
Date: Sat, 23 Mar 2024 09:22:28 +0000
Message-ID: <298088.c2016423406@nixpkgs.nixlore.dev>
In-Reply-To: <298088@nixpkgs.nixlore.dev>
References: <298088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298088#issuecomment-2016423406
X-GitHub-Login: jonboh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I don't have any macOS machine with which to test the `darwin` builds.
I've tried with `nix-build -A opcua-commander --arg crossSystem '{ config = "aarch64-darwin"; }'`, but I get that nodejs is marked as broken (which seems a bit strange...). Any tips?

I could mark the package with `platforms = ["x86_64-linux"]`, I have never used the application outside Linux (x86_64), I'm not sure if it is supported in other platforms.
