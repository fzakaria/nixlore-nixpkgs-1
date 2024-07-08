From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate python packages from nose to pynose
Date: Mon, 08 Jul 2024 21:15:49 +0000
Message-ID: <311054.c2215336979@nixpkgs.nixlore.dev>
In-Reply-To: <311054@nixpkgs.nixlore.dev>
References: <311054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311054#issuecomment-2215336979
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In https://github.com/mdmintz/pynose/issues/16 and https://github.com/mdmintz/pynose/issues/26 it was revealed that pynose is not licenses.mit as announced.

I'm not familiar with nose/pynose, but I'm wondering if something like `lib.licenses.unfree // { shortName = "disputed"; }` could be adopted for similar situations. Ofc this would nonetheless require making the package a leaf node, possibly rendering the exercise futile
