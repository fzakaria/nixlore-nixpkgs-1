From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix local dependencies; help needed to add rquickshare
Date: Tue, 07 May 2024 12:20:49 +0000
Message-ID: <307840.c2098278602@nixpkgs.nixlore.dev>
In-Reply-To: <307840@nixpkgs.nixlore.dev>
References: <307840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307840#issuecomment-2098278602
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think there is but yarn2nix is the only thing that supports it.
> 
> https://github.com/NixOS/nixpkgs/blob/master/doc%2Flanguages-frameworks%2Fjavascript.section.md There's an example for how the pkgConfig property is used in there, but I _think_ you can just replace it with the new derivation.
> 
> pkgConfig.core_libs = derivation

Okay, that works like a charm, thanks a lot

Now I'm stuck building the tauri-app but i think i wont try that soon unfortunately
