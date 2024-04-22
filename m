From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] ninja: 1.11.1 -> 1.12.1
Date: Mon, 22 Apr 2024 06:50:51 +0000
Message-ID: <303416.c2068616603@nixpkgs.nixlore.dev>
In-Reply-To: <303416@nixpkgs.nixlore.dev>
References: <303416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303416#issuecomment-2068616603
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see you used hash for the file before `fetchpatch` edited it (which is the difference from `fetchurl`).

@vcunat Thanks for the fix!
I am having trouble locally building meson, coreutils check is failing for some reason locally

And ofborg can't build as it can't apply the commit patch. Weird. Any sugggestions will be helpful.

Edit: rebased to d8076340ddc31677bc80258d058fc28d83867f62
