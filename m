From: "IllustratedMan-code" <IllustratedMan-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ventoy*: Questionable upstream
Date: Thu, 28 Aug 2025 14:00:24 +0000
Message-ID: <404663.c3233624525@nixpkgs.nixlore.dev>
In-Reply-To: <404663@nixpkgs.nixlore.dev>
References: <404663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-3233624525
X-GitHub-Login: IllustratedMan-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MarkRijckenberg Fixing the shebang worked for me. I just hadn't included it in the commit for some reason (which is why the remote flake didn't work). @NovaViper Not sure how it worked for you though, maybe you've symlinked something to /bin/bash in the past. 

I've submitted a [pull request with the flake support](https://github.com/Mexit/MultiOS-USB/pull/33). I'm thinking about drafting a pull request in nixpkgs, think I'll have trouble getting it merged?
