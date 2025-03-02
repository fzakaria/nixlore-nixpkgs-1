From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2x: init at 6.4.0
Date: Sun, 02 Mar 2025 19:38:18 +0000
Message-ID: <385636.c2692873560@nixpkgs.nixlore.dev>
In-Reply-To: <385636@nixpkgs.nixlore.dev>
References: <385636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385636#issuecomment-2692873560
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NickCao There's no need for hostility, I will push a fix asap.

Don't worry @matteo-pacini, there was no hostility in Nick's comment.



> Re repositories, I still think my approach would work better and I don't see that as a maintenance hassle (?)

The hassle consists in manually updating the `rev`s and `hash`es of each dependency.
It's not too annoying, but `fetchSubmodules = true;` is still easier.
Now, if the closure size really becomes enormous, then maybe it would need to be aborted.

> I do not see an advantage in pulling in the whole of `boost` (gigabytes?)

Is the `git clone boost` this big?
