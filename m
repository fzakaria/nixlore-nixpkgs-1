From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres fails to start when template database with collation version mismatch is needed at startup
Date: Wed, 03 Dec 2025 12:22:27 +0000
Message-ID: <318777.c3606608689@nixpkgs.nixlore.dev>
In-Reply-To: <318777@nixpkgs.nixlore.dev>
References: <318777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318777#issuecomment-3606608689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code changed since yesterday 😅 

https://github.com/NuschtOS/nixos-modules/blob/00e95843663c34946a934adec286e8ea166b5bfe/modules/postgres.nix#L423-L426


Ah, that's interesting. 🤔 I think I might look into integrating amcheck. Since the postgres module doesn't accept any new features, I have don't plan to upstream anything related to that.

I don't really would like to pin a glib myself, as that probably has issues with newer compilers or breaks something somewhere else.
