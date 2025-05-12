From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.99.32846 -> 1.100.03093
Date: Mon, 12 May 2025 11:02:14 +0000
Message-ID: <406381.c2872073151@nixpkgs.nixlore.dev>
In-Reply-To: <406381@nixpkgs.nixlore.dev>
References: <406381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406381#issuecomment-2872073151
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything that requires more attention than usual?

As [mentioned](https://github.com/NixOS/nixpkgs/pull/406381#issuecomment-2871485931), it is simply unclear to me how https://github.com/NixOS/nixpkgs/issues/405528#issuecomment-2866110291 can affect vscodium (it is very related to the 1.100 bump).


Edit: I verified that when installing extensions under vscode 1.100 failed on signature check, vscodium 1.100 works fine.
