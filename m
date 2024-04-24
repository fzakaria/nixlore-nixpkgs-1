From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: add codemirror.dlang.org to the list of dub mirrors
Date: Wed, 24 Apr 2024 22:21:59 +0000
Message-ID: <301963.c2075949590@nixpkgs.nixlore.dev>
In-Reply-To: <301963@nixpkgs.nixlore.dev>
References: <301963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301963#issuecomment-2075949590
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO having a special case for `lib.fakeHash` is weird.
When needing to generate a new hash, I usually don't reset the hash to an empty string or `lib.fakeHash`, but instead only change 1 character of the previous hash to invalidate it.
