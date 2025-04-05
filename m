From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: when building with js backend, output jsexe directory alongside executable
Date: Sat, 05 Apr 2025 14:07:18 +0000
Message-ID: <383528.c2780740802@nixpkgs.nixlore.dev>
In-Reply-To: <383528@nixpkgs.nixlore.dev>
References: <383528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383528#issuecomment-2780740802
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that makes tons of sense. :laughing:

The other thing is the intermediates stuff. I know we have but I don’t know anything about it. Are you using it?
Does the logic interfere with what you are trying to do here or are you just trying to keep intermediates also working when compiling to js? If so, have you tested that this helps?
