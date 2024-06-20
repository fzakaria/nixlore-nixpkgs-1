From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: remove with-app-basename flag that exposes LibreWolf in the user agent string when resistFingerprinting is disabled
Date: Thu, 20 Jun 2024 11:15:45 +0000
Message-ID: <321083.c2180423141@nixpkgs.nixlore.dev>
In-Reply-To: <321083@nixpkgs.nixlore.dev>
References: <321083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321083#issuecomment-2180423141
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i apologize for all of that, i'm still kinda new to all this

Read the docs. There are contribution guidelines. And they are helpful.
In case you don't, you'll be wasting reviewers time reminding you of basic things.
Which only detracts from what you are trying to accomplish.

> should be good now

Then, you should add as reviewers the `meta.maintainers` of package. (ping if you can't)

https://github.com/NixOS/nixpkgs/blob/dc018d967b98c6b558e0c815015af949e722e2bf/pkgs/applications/networking/browsers/librewolf/default.nix#L20C43-L20C60

(I just added them as reviewers for you.)

---

On commit message, I still think that commit message is far too long. And it's not fully in lowercase.

I'd suggest removal of:
> hurting privacy and web compatibility

But still, as it is now, it is better still.

---

I won't be reviewing your PR further because I'm not a maintainer of this package.
And I don't have opinions on matter.
