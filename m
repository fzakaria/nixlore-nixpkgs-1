From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feedback wanted: Enable git by default
Date: Tue, 09 Jul 2024 21:30:15 +0000
Message-ID: <325924.c2218764173@nixpkgs.nixlore.dev>
In-Reply-To: <325924@nixpkgs.nixlore.dev>
References: <325924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325924#issuecomment-2218764173
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about this - there are two possible arguments in my mind against it:
* It increases the default closure size about 300+MB
```
/nix/store/ln3rnyn8yklr8j21a9i6s0s501lhdii6-git-2.45.2	 311.0M
```
* It adds a possible vector on systems that will have it enabled by default without needing it

Whats your motivation? Why not having a profile in your config to enable it by default for your systems?
