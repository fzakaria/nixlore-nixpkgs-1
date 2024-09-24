From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: add a warning about its experimental state
Date: Tue, 24 Sep 2024 18:12:55 +0000
Message-ID: <344251.c2371981968@nixpkgs.nixlore.dev>
In-Reply-To: <344251@nixpkgs.nixlore.dev>
References: <344251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344251#issuecomment-2371981968
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Agreed. Are you suggesting having a warning that links to upstream's docs is appropriate? (As implemented in this PR)
> 
> No, I just meant that users should use upstream docs to find out this information. If it's not important enough for upstream to handle with an in-app popup or something, then I don't think we need to go out of our way to do that for them.

Gotcha. I agree we shouldn't be putting in too much effort here, hence why I haven't implemented anything like runtime crash detection or versioned config directories.

I do see value in the low-effort warning, though, even if it is an ugly solution.

My view is that users updating their app via a package manager are unlikely to be referencing upstream's docs, unless the package manager highlights to them that there is an issue worth their attention.

This is in contrast to users who install the software manually, by visiting upstream and downloading (e.g.) an appimage.
