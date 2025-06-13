From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yeahwm: switch lesstif to motif
Date: Fri, 13 Jun 2025 02:22:07 +0000
Message-ID: <414901.c2968784854@nixpkgs.nixlore.dev>
In-Reply-To: <414901@nixpkgs.nixlore.dev>
References: <414901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414901#issuecomment-2968784854
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package was introduced back 2020 with version 0.3.5 meaning there has not been any update and upstream is probably abandoned. I doubt that the initial version was even functional (on nixpkgs), because [it was added alongside 3 other wm, and not marked as tested](https://github.com/NixOS/nixpkgs/pull/87716) on top of having no mechanism to handle the `config.h` properly (like dwm or ragnar). It also has been maintainerless for a while. 

I think it is indeed just better to remove it
