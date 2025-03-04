From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Tue, 04 Mar 2025 22:06:39 +0000
Message-ID: <387072.c2699052695@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-2699052695
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that a lot of these points are pretty uncontroversial (even `with lib` bans have an extremely legitimate reason to just be done without debate or bureaucracy: source code ambiguity messing up language servers etc), but also *even if* we write them down it needs to be CI'd and ideally automated fixes be available, or else we have replaced "the style guide doesn't exist so nobody read it" with "the style guide was too long so nobody read it or enforced it consistently".

Personally I think that this kind of thing should just be a commentary period and then it's done, especially if it has a good reason to just be done.
