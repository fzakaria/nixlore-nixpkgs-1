From: "syntaxman" <syntaxman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kmscon does not reset when login shell exits
Date: Fri, 21 Jun 2024 10:58:08 +0000
Message-ID: <315198.c2182523405@nixpkgs.nixlore.dev>
In-Reply-To: <315198@nixpkgs.nixlore.dev>
References: <315198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315198#issuecomment-2182523405
X-GitHub-Login: syntaxman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, there was another fork from [Aetf's](https://github.com/Aetf/kmscon) version:  [MacSlow/kmscon](https://github.com/MacSlow/kmscon)   It has several improvements.  Those were included in a PR that Aetf never applied, unfortunately.  I doubt he ever even saw the PR. 

I rather hoped that MacSlow would be willing to take over the project and keep it going.  At this point, it would be nice if the derivation for this package included those patches.  I'm not knowledgeable enough about nix to create or override the derivation myself, at least not yet.
