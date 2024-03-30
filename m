From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql{12,13}Packages.pg_safeupdate: 1.5 -> 1.4
Date: Sat, 30 Mar 2024 13:25:26 +0000
Message-ID: <299136.c2028053704@nixpkgs.nixlore.dev>
In-Reply-To: <299136@nixpkgs.nixlore.dev>
References: <299136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299136#issuecomment-2028053704
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To the core issue: Is 1.4 still maintained? Most importantly, does it receive security fixes if any? I'm asking because if upstream doesn't adhere to the version lifecycle from postgresql we have bad cards already. I know that other (LTS) distros are patching out stuff more aggressively, but I don't think we can do it on a larger scale given how small we are (in comparison to e.g. Debian) vs. how many things we have packaged in here.

If both are well-maintained, then this is fine for me.
My problem however with a general policy is (short of the upstream maintenance topic): what if the rest of the package has changed significantly as well (e.g. the build system is completely rewritten). Then I'd have to maintain two packages effectively. We should take that into account, not sure what to do about it though.
