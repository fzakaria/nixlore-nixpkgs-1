From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Megasync_and_megacmd_refuse_to_build,_because_package_?= =?utf-8?q?=E2=80=98freeimage-unstable-2021-11-01=E2=80=99_is_marked_as_in?= =?utf-8?q?secure?=
Date: Fri, 22 Mar 2024 22:56:21 +0000
Message-ID: <290949.c2016054973@nixpkgs.nixlore.dev>
In-Reply-To: <290949@nixpkgs.nixlore.dev>
References: <290949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290949#issuecomment-2016054973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dotlambda it was more about ignoring a broken derivation when attempting to update. right now if a single derivation is broken you cannot update the whole system.

That is the whole point of NixOS and a desired feature. If the defined config cannot be built, the built should fail.

> it would be nice to be able to tell it "update everything but that derivation" with just a command line argument.

You can impurely ignore that a package is marked broken but if it can't be built, then you must change your config and since there is no true one was to fix this, it cannot be easily done in a simple step.
