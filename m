From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discuss how many versions of Kernel flavors to keep
Date: Sun, 06 Oct 2024 20:03:51 +0000
Message-ID: <346018.c2395567202@nixpkgs.nixlore.dev>
In-Reply-To: <346018@nixpkgs.nixlore.dev>
References: <346018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346018#issuecomment-2395567202
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It uses the mainline json so if it isn't removed there it will keep adding them back

Sure, but for the "only LTS & latest"-approach we'll just pick two from kernels-org.json which should fix the underlying issue of obsolete entries in there.

> I am not sure if we have a programmatic way of telling which kernel is the latest LTS

I don't think there is, at least on eval time. But I think it's perfectly fine to either specify the latest LTS or to just use the default `pkgs.linux` (which is a recent LTS).
