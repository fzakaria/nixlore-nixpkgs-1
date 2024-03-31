From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.withPackages: do not override .out, .all attributes
Date: Sun, 31 Mar 2024 14:28:04 +0000
Message-ID: <296751.c2028771778@nixpkgs.nixlore.dev>
In-Reply-To: <296751@nixpkgs.nixlore.dev>
References: <296751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296751#issuecomment-2028771778
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't reproduce it on my machine

I reproduced it by running `nixUnstable`.
```
nix shell nixpkgs#nixUnstable
nix shell nixpkgs#texliveMedium
```
This should be flagged as a Nix regression, I think. In the meanwhile I'll mitigate it on the Nixpkgs side, somehow.
