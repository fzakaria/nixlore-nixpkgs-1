From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: Remove recursivePthLoader from Python wrapper
Date: Wed, 21 Feb 2024 04:29:02 +0000
Message-ID: <273673.c1955870181@nixpkgs.nixlore.dev>
In-Reply-To: <273673@nixpkgs.nixlore.dev>
References: <273673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273673#issuecomment-1955870181
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A side note re rebasing: Moving things to `by-name` before the automatic transition is annoying as hell because it invalidates existing PRs.
Don't migrate things there manually, it's better to rip the proverbial migration bandaid off in one go. 

cc @AndersonTorres
