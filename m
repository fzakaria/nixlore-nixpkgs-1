From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: resholve: When an overlay replaces `resholve`, `resholve.writeScriptBin` is unaffected
Date: Sat, 21 Jun 2025 19:08:09 +0000
Message-ID: <418458.c2993727701@nixpkgs.nixlore.dev>
In-Reply-To: <418458@nixpkgs.nixlore.dev>
References: <418458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418458#issuecomment-2993727701
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is collateral damage from the weird override dance we have to do to narrowly-enable python2, or if it predated that. 

It might be instructive to see if this approach worked on a nixpkgs rev predating whenever knownVulnerabilities was set on python2 (I think this was early 2023)?

(This is worth sorting out if it isn't an intrinsic byproduct of the vuln stuff, but if I can find time my first focus will be to get the release cut for you and PRed. I'll comment on that in abathur/resholve#103.)
