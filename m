From: "elijahimmer" <elijahimmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a `meta.instructions` field
Date: Tue, 14 Nov 2023 00:16:02 +0000
Message-ID: <267284.c1809337605@nixpkgs.nixlore.dev>
In-Reply-To: <267284@nixpkgs.nixlore.dev>
References: <267284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267284#issuecomment-1809337605
X-GitHub-Login: elijahimmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean by other options in the module? My recommendation would be to target the package directly, not the module (a module might not even exist for this package).
I misunderstood you there, a little, I thought you were talking about a module for it.

I also agree that searching the manual isn't the best, but more often then not wikis fall behind and are hard to maintain, the arch wiki being one of them that do work well.

Yet I am not sure this is the correct solution. This can be useful if limited to something like adding to udev, but udev is only one of the few options things that would be an instruction. The issue is that you would be maintaining not just a manual that gives this information, but it would also be in the code. Anytime you state something twice, there will be times when one of them is out of sync, and that is one of the reasons for not wanting to maintain a wiki as well as a manual.

I don't think that it is really an issue with needing more data on the package, as the manual has the information (or atleast should), but maybe adding manual links or snips to the nixpkgs search when you click on a package, as that has the same effect you are looking for while not adding multiple sources of information.

It is not an issue of lack of information (as it should be int he manual), but of lack of convenience which I think is the problem.

I could not think of other cases for instructions that would be useful, and should not be in the manual (tell me if you can think of any).
