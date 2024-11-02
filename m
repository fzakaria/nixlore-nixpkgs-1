From: "RVxLab" <RVxLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dkjson
Date: Sat, 02 Nov 2024 00:49:31 +0000
Message-ID: <345965.c2452770832@nixpkgs.nixlore.dev>
In-Reply-To: <345965@nixpkgs.nixlore.dev>
References: <345965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345965#issuecomment-2452770832
X-GitHub-Login: RVxLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The hash should be proper in nixpkgs, right now.

Ah, sweet!

> Or do you mean to prevent accidental breakage?

Pretty much that. Looking at past issues this wasn't the first time this happened, nor do I think it'll be the last. So as an interim solution I just want to create an overlay where I can temporarily fix it myself should this happen again, though with how quickly you guys tend to be with these things it may not be needed.
