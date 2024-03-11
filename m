From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update pkgs/build-support/coq/default.nix to match new best practices
Date: Mon, 11 Mar 2024 22:09:56 +0000
Message-ID: <294372.c1989533896@nixpkgs.nixlore.dev>
In-Reply-To: <294372@nixpkgs.nixlore.dev>
References: <294372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294372#issuecomment-1989533896
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/moderation  while I believe the contents of this issue is perfectly legit, I'm afraid the phrasing is not "fostering an open and welcoming environment".

I will gladly replace the "top-level nested with" by appropriate `inherit (relevant-namespace) relevant-contents`, if I get confirmation that this is the desired style, and of course document the file when time allows, unless someone beats me to it. As for the rest I would appreciate pointers to said best practices and constructive feedback on how to improve the file w.r.t. `meta` and `lib` while preserving the same features.
