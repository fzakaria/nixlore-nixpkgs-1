From: "DaniD3v" <DaniD3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] sddm.theme => sddm.themePackage
Date: Mon, 16 Jun 2025 07:47:31 +0000
Message-ID: <412905.c2975454044@nixpkgs.nixlore.dev>
In-Reply-To: <412905@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905#issuecomment-2975454044
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any reason to leave this marked as a draft?

Check the TODO in the top comment.
I still need to add a few core features.

I'm thinking about making a follow-up PR that ports all of the packages tho because that will probably take a bit longer.
The only problem is that I need to keep the old themeName option in that case because unported themes couldn't be used otherwise.

If someone wants to help with porting the packages (/ testing the themes) feel free to.
