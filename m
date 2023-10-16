From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vpn-slice: add iproute2,iptables to propagatedBuildInputs
Date: Mon, 16 Oct 2023 11:26:34 +0000
Message-ID: <261216.c1764264849@nixpkgs.nixlore.dev>
In-Reply-To: <261216@nixpkgs.nixlore.dev>
References: <261216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261216#issuecomment-1764264849
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know the procedure for handing over maintainership and can't find anything with a cursory search, but I'll see what we can do to get this sorted.

I also didn't find anything specific to "handing over", but the [maintainers readme](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) seems to indicate that it's as simple as removing the current maintainer from `meta.maintainers` and adding the new one:

> ### [How to lose maintainer status](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-lose-maintainer-status)
>
> Maintainers who have become inactive on a given package can be removed. This helps us keep an accurate view of the state of maintenance in Nixpkgs.
>
> The inactivity measure is currently not strictly enforced. We would typically look at it if we notice that the author hasn't reacted to package-related notifications for more than 3 months.
>
> Removing the maintainer happens by making a PR on the package, adding that person as a reviewer, and then waiting a week for a reaction.
>
> The maintainer is welcome to come back at any time.

---

> Would you be interested in becoming the maintainer of this package?

Yes.

---

P.S.: Thank you for taking the time to sort this out, even though you're not actively using NixOs anymore!
