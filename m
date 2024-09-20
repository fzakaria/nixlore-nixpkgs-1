From: "0x42697262" <0x42697262@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-modules
Date: Fri, 20 Sep 2024 01:38:20 +0000
Message-ID: <339507.c2362539034@nixpkgs.nixlore.dev>
In-Reply-To: <339507@nixpkgs.nixlore.dev>
References: <339507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339507#issuecomment-2362539034
X-GitHub-Login: 0x42697262
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you set the hash to a blank string nix should throw something along the lines of mismatched sha here's the correct one. Then you just use the one that nix provided

That's what I was expecting to happen. There should be a `Got` word somewhere in the logs but it only showed something like `using AAAA...AAA=`.
