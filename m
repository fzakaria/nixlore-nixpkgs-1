From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruffle_desktop doesn't properly get current time due to "deterministic" build feature
Date: Tue, 13 Feb 2024 01:59:39 +0000
Message-ID: <285887.c1940212113@nixpkgs.nixlore.dev>
In-Reply-To: <285887@nixpkgs.nixlore.dev>
References: <285887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285887#issuecomment-1940212113
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, the sshx example looks nice, and symlinkJoin seems reasonable to me for the overall package.  Though on further reflection, it also seems potentially reasonable to deprecate the top-level ruffle package and give an error suggesting the child packages instead.  I'm pretty sure I've seen this sort of behavior before, but I'm not sure what the typical Nixpkgs policy would be for this sort of change.

And while I'm somewhat interested in trying to put this together, I'm unlikely to get to it in the near future.  If it's still open in a month or two, maybe I'll give it a shot.  For the moment though, a local build with `--package=ruffle_desktop` is working well enough.
