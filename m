From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Wed, 08 Jan 2025 00:50:10 +0000
Message-ID: <355847.c2576495395@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2576495395
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * do the periodic merges with an app token, which should allow triggering CI and thus eval?

Sounds like the most appropriate/easiest option. Perhaps we can reuse nix-backports app token here. It does seem like it has commit perms (Repository: read write) https://github.com/NixOS/org/issues/38

EDIT: new request https://github.com/NixOS/org/issues/54
