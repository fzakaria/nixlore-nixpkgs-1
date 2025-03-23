From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad-qt6: Qt6 version (with wayland per default)
Date: Sun, 23 Mar 2025 22:34:58 +0000
Message-ID: <360531.c2746516756@nixpkgs.nixlore.dev>
In-Reply-To: <360531@nixpkgs.nixlore.dev>
References: <360531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360531#issuecomment-2746516756
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I would have a separate commit for just the reformatting and have it be the first commit. Lastly only the first commit message matches the commit message guidelines by having the package name as the prefix.
> 
> I'd suggest the same. By separating the changes into two commits, you will get a PR that is much easier to review. Also, the commit message isn't perfect, it should at least start with `freecad:` or `freecad-qt6:` instead of `freecad 1.0.0:`.

I improved the commit message.
As for "reformatting", there is no isolated reformatting in this PR, so splitting is not easily possible; the derivation was significantly refactored to support the Qt5/Qt6 conditionals.
