From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evcxr: 0.17.0 -> 0.19.0
Date: Mon, 28 Apr 2025 07:39:15 +0000
Message-ID: <402167.c2834258321@nixpkgs.nixlore.dev>
In-Reply-To: <402167@nixpkgs.nixlore.dev>
References: <402167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402167#issuecomment-2834258321
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why can this not be done through a .patch?

It can and there would be no difference, really. I just prefer to substitute text whenever the change is simple because of the smaller diff, compared to patching.

> Isn't it better to just disable those broken tests until upstream deals with it?

Well, the tests themselves aren't bad, per se. It's just that something on our end might be triggering the failure when those types are missing. Not sure exactly why this happens, but I don't think we need to disable them entirely.

> Does the darwin build still work this way? I guess OfBorg will tell...

Seems that it [builds fine](https://github.com/NixOS/nixpkgs/pull/402167/checks?check_run_id=41236006708)
