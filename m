From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overview of the Apple source releases bump
Date: Wed, 06 Mar 2024 13:46:46 +0000
Message-ID: <273425.c1980913317@nixpkgs.nixlore.dev>
In-Reply-To: <273425@nixpkgs.nixlore.dev>
References: <273425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273425#issuecomment-1980913317
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re source selection, I haven't really thought about it. I think it would currently go in the wrong direction though, it enables subbing SDK things into a "source release" rather than the other way around, which I think is what we'd actually want, i.e., start from an SDK and only overlay bits of source releases when we manage to make them functional enough?

The compatibility is not an explicit policy, it's just a consequence of Apple's source dump model of FOSS.
