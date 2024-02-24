From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Megasync_and_megacmd_refuse_to_build,_because_package_?= =?utf-8?q?=E2=80=98freeimage-unstable-2021-11-01=E2=80=99_is_marked_as_in?= =?utf-8?q?secure?=
Date: Sat, 24 Feb 2024 00:20:30 +0000
Message-ID: <290949.c1962168950@nixpkgs.nixlore.dev>
In-Reply-To: <290949@nixpkgs.nixlore.dev>
References: <290949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290949#issuecomment-1962168950
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda it was more about ignoring a broken derivation when attempting to update.
right now if a single derivation is broken you cannot update the whole system.

it would be nice to be able to tell it "update everything but that derivation" with just a command line argument.
