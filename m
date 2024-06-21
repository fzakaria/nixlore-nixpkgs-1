From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Fri, 21 Jun 2024 13:50:49 +0000
Message-ID: <318647.c2182796558@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2182796558
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've managed to make some progress, although I don't know how this happened exactly 😅 

![image](https://github.com/NixOS/nixpkgs/assets/5892127/afde3b7b-f267-4a39-b016-934a1636b16f)

It seems like the APPIMAGE that is being set through the makeWrapper isn't reading `$out` correctly.
