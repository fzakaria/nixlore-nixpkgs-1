From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: 3.7.0 -> 3.7.1
Date: Tue, 19 Mar 2024 14:02:33 +0000
Message-ID: <297119.c2007265885@nixpkgs.nixlore.dev>
In-Reply-To: <297119@nixpkgs.nixlore.dev>
References: <297119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297119#issuecomment-2007265885
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt no, a change was made to the nixosTests to support running on darwin. There's probably a better global fix to be made, but this will let us move forward here with functioning tests.

I use this package on darwin, so I want it to keep working. :)
