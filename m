From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: resholve: When an overlay replaces `resholve`, `resholve.writeScriptBin` is unaffected
Date: Fri, 27 Jun 2025 19:27:58 +0000
Message-ID: <418458.c3014164513@nixpkgs.nixlore.dev>
In-Reply-To: <418458@nixpkgs.nixlore.dev>
References: <418458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418458#issuecomment-3014164513
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if this is collateral damage from the weird override dance we have to do to narrowly-enable python2, or if it predated that.
> 
> It might be instructive to see if this approach worked on a nixpkgs rev predating whenever knownVulnerabilities was set on python2 (I think this was early 2023)?

I ended up finding a fix for this and submitting it as  #420618. It probably would have been instructive to test an older Nixpkgs revision, but I didn’t bother. That being said, you were right. This problem was related to the weird override dance we have to do to narrowly-enable python2.
