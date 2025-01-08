From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.mathcomp: 2.2.0 -> 2.3.0
Date: Wed, 08 Jan 2025 13:01:44 +0000
Message-ID: <371472.c2577619866@nixpkgs.nixlore.dev>
In-Reply-To: <371472@nixpkgs.nixlore.dev>
References: <371472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371472#issuecomment-2577619866
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, according to git blame, some "Silvan Mosberger" (@infinisil ?) decided that it was a good idea to autoreformat everything, it's a pure disaster.

Yes, I tried to dig into that and realized the reformatting had been approved, but I did not find (yet?) an exception mechanism. I have no doubt the code is better formatted now, except for DSL like applications like this one where we really want to read a matrix, and not a vertically aligned list :confused:
