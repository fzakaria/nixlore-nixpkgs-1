From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg: 2024.03.19 -> 2024.03.25
Date: Mon, 01 Apr 2024 16:15:24 +0000
Message-ID: <300574.c2030079295@nixpkgs.nixlore.dev>
In-Reply-To: <300574@nixpkgs.nixlore.dev>
References: <300574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300574#issuecomment-2030079295
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that our current vcpkg version (currently in master) will attempt to install a compromised version of `xz` but will fail. This update don't fix the problem yet, as vcpkg hasn't published a new tag with the downgrade.

More about the issue: microsoft/vcpkg#37893 

PR that fixed the issue (not released in a tag yet): microsoft/vcpkg#37841

I think we should merge that update since installing the compromised version will fail, but keep a close eye to merge the next tag as soon as published.
