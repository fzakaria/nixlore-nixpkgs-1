From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carburetor: init at 5.0.0
Date: Sun, 22 Dec 2024 16:16:04 +0000
Message-ID: <309642.c2558506914@nixpkgs.nixlore.dev>
In-Reply-To: <309642@nixpkgs.nixlore.dev>
References: <309642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309642#issuecomment-2558506914
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't know what changed, but onion links started working in firefox

If you're talking about the latest [push](https://github.com/NixOS/nixpkgs/compare/9a96ceb2e43fa04ba5b26bb1c509bcba70b39be4..b7d18fcd249d8e7880b474ee7a394d970626cb14), I added the missing tractor patch.

The default bridges couldn't connect on my network. It works on obs4.
In the preferences>Bridges menu there's an option to change the transport type. But you need to manually set the executable file. It might be worth it to patch this as well. snowflake and obfuscated are packaged on nix. but I couldn't find the conjure one.
