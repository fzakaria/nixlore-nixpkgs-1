From: "arobertn" <arobertn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make update script shebangs independent of the current working directory
Date: Mon, 21 Jul 2025 08:38:28 +0000
Message-ID: <425551.c3095741205@nixpkgs.nixlore.dev>
In-Reply-To: <425551@nixpkgs.nixlore.dev>
References: <425551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425551#issuecomment-3095741205
X-GitHub-Login: arobertn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My perspective is that of a non-expert, "casual" Nix user focused on its use as an aid to setting up consistent development environments. I don't even know what an "update script" is in this context. The `-E` expression above looks like a rather complicated convention, but if these update scripts are specific to Nix internals and maintained by the core team, then that can be tolerated in order to not make a wider-impacting change to the `-I` behavior. In any case the latter should be judged in a broader context where being consistent (both within Nix argument handling and with script include path conventions for other languages) and convenient for the most common use cases would be the factors to weigh. It seems to me given the scant attention to #5088 and the `-I` comment in particular everything is likely as it should be already.
