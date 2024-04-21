From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bite: init at 0.2.1
Date: Sun, 21 Apr 2024 06:33:38 +0000
Message-ID: <304829.c2067924956@nixpkgs.nixlore.dev>
In-Reply-To: <304829@nixpkgs.nixlore.dev>
References: <304829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304829#issuecomment-2067924956
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me, but didn't know `autoPatchelfHook` doesn't work on darwin, so we either need something like https://github.com/NixOS/nixpkgs/blob/68165781ccbe4d2ff1d12b6e96ebe4a9f4a93d51/pkgs/development/misc/msp430/mspdebug.nix#L44, or just wrap the binary like you did before
