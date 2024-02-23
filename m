From: "simonhollingshead" <simonhollingshead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtest: 1.12.1 -> 1.14.0
Date: Fri, 23 Feb 2024 17:26:23 +0000
Message-ID: <282245.c1961717599@nixpkgs.nixlore.dev>
In-Reply-To: <282245@nixpkgs.nixlore.dev>
References: <282245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282245#issuecomment-1961717599
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that I've now interacted with all x86-64 linux builds where the error message contains the C++14 gtest error message.

All are associated with this PR, above.

Note that in four cases, I've either nudged an existing version bump PR or filed an update request.  These are all cases where upstream have fixed gtest but where there seems to be some complicating factor (e.g. just updating to a new version causes a compile error unrelated to gtest, or one thing can't update until some other thing is ready).  In these cases I feel it's better to defer to maintainers.
