From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magicard-cups-driver: init at 1.4.0
Date: Sat, 07 Sep 2024 13:02:03 +0000
Message-ID: <338852.r2287488569@nixpkgs.nixlore.dev>
In-Reply-To: <338852@nixpkgs.nixlore.dev>
References: <338852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338852#pullrequestreview-2287488569
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I find the `mkDerivation rec` pattern here very reasonable. No need for `finalAttrs`.

Thanks for making the `meta.longDescription` less verbose in one of the force-pushes.

And I like that this doesn't just vendor some modified `CMakeLists.txt` but instead takes the old one and patches it.
I don't think that happens a lot in nixpkgs, but I highly appreciate it, because this makes it extremely transparent what was done.

Still, let's hope they fix it next release or whatever.

Oh and welcome to the madness that calls itself nixpkgs :)

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
