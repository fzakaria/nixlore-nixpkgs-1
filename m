From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/misc/nixpkgs add setting nixpkgs.config.allowUnfreePackages = ["list" "of" "packages"]
Date: Thu, 10 Apr 2025 05:21:48 +0000
Message-ID: <396595.c2791591085@nixpkgs.nixlore.dev>
In-Reply-To: <396595@nixpkgs.nixlore.dev>
References: <396595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396595#issuecomment-2791591085
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Not quite sure I get you, that error is from a check in a GitHub runner - not from my system. From reading the code it seems likely (though I didn't find anything definitive) that what I am doing in the code, that is setting something in nixpkgs.config from inside nixpkgs is unwanted? I don't quite grok the message and the code that generates it so the intent of that error message is not clear to me.
