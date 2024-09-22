From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp-unwrapped: 11.17.8 -> 11.18.1
Date: Sun, 22 Sep 2024 09:15:30 +0000
Message-ID: <340936.r2320580273@nixpkgs.nixlore.dev>
In-Reply-To: <340936@nixpkgs.nixlore.dev>
References: <340936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340936#pullrequestreview-2320580273
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> A test defined in `passthru.tests` did not pass.

This was only a transient failure due to a breakage on `master` w.r.t test VMs, _nothing_ to do with Floorp itself.

Just rebased the update branch on latest `master`, tests were successful. My usual smoke tests also did not show anything unusual.

Release notes: https://blog.ablaze.one/4502/2024-09-00/
Git changelog: https://github.com/Floorp-Projects/Floorp/compare/v11.17.8...v11.18.1

Reviewed-by: christoph-heiss <christoph-heiss@users.noreply.github.com>
