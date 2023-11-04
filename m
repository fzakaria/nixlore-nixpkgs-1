From: "yliceee" <yliceee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Sat, 04 Nov 2023 01:36:02 +0000
Message-ID: <265056.c1793289068@nixpkgs.nixlore.dev>
In-Reply-To: <265056@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#issuecomment-1793289068
X-GitHub-Login: yliceee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I got it to run after changing cargoHash but it crashes for me. Don't know how we usually handle groups in nixpkgs.
>
> Usually a `programs.<name>.enable` or `services.<name>.enable` nixos option is added that configures the required permissions.

@FliegendeWurst Do you have any examples of what you're talking about here? I can't find any modules in nixpkgs that add the current users to certain groups, which is how I interpreted this.
