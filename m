From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnpypp: init at 0-unstable-2025-06-22
Date: Fri, 04 Jul 2025 14:02:42 +0000
Message-ID: <422095.c3036390166@nixpkgs.nixlore.dev>
In-Reply-To: <422095@nixpkgs.nixlore.dev>
References: <422095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422095#issuecomment-3036390166
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it should be added, the maintenance and number of users does not meet the contribution documentation requirements. And the documentation requires that the library should be used by at least one piece of software.

The immediate upstream (https://github.com/mreininghaus/cnpypp) might not have many users/stars, but it's based on an older (and even more unmaintained) project that does appear to be considerably more popular: https://github.com/rogersce/cnpy. People that know this code better than me claim that the upstream I'm using here is the most appropriate for this family of related projects.

In the meantime I've started a discourse topic (https://discourse.nixos.org/t/can-i-add-libraries-with-no-dependents-inside-nixpkgs/66396) to establish whether the documentation you're quoting applies to in-tree users/dependents only. I suspect that if this is applied strictly across all of nixpkgs, then it would affect quite a few packages.
