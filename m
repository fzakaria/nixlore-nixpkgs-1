From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.rimraf: drop
Date: Wed, 01 Oct 2025 14:10:51 +0000
Message-ID: <411770.c3356539854@nixpkgs.nixlore.dev>
In-Reply-To: <411770@nixpkgs.nixlore.dev>
References: <411770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411770#issuecomment-3356539854
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is a library, and thus provides no value to be in nixpkgs
> 
> It's also used as a CLI utility, e.g. to make portable npm scripts. I don't use it personally, and I don't have an opinion on this PR, just wanted to point it out.

That's true, however if users want to do that, they should have rimraf installed with their project.
