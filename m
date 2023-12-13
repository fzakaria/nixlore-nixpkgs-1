From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flake: allow specifying the lib argument to nixosSystem
Date: Wed, 13 Dec 2023 13:10:50 +0000
Message-ID: <273942.c1853892128@nixpkgs.nixlore.dev>
In-Reply-To: <273942@nixpkgs.nixlore.dev>
References: <273942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273942#issuecomment-1853892128
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really like this attitude. It's a lot of hassle to get things into nixpkgs, especially when they are not necessarily widely useful.

This attitude also makes it unnecessarily difficult to experiment with things or work on future contributions. I don't think it's your life goal either to protect people from themselves or from using nixpkgs in the way they like to (and maybe end up contributing back parts of it when they work out well).

So what's the downside of keeping things flexible, open, and extensible for those who want to experiment?
Do we really want to lock things down to the point where you need to fork the repo in order to add a function to lib?
