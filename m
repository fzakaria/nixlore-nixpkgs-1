From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Flatpak: NixOS-integrated Flatpak package management
Date: Thu, 10 Oct 2024 00:36:48 +0000
Message-ID: <347605.c2403672717@nixpkgs.nixlore.dev>
In-Reply-To: <347605@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605#issuecomment-2403672717
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really wouldn't call this declarative because package versions automatically update, and are tied to flatpak's servers, not nixpkgs.

I can understand the idea here, but I'm honestly not super for it because it sounds like a very quick maintainer burden. Imagine a random package update suddenly stops working, the first place people will come to is here, not upstream.
