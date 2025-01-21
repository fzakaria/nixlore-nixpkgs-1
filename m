From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lvm2: put the profile scripts into `etc/profile.d`
Date: Tue, 21 Jan 2025 20:02:32 +0000
Message-ID: <373288.r2565585698@nixpkgs.nixlore.dev>
In-Reply-To: <373288@nixpkgs.nixlore.dev>
References: <373288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373288#pullrequestreview-2565585698
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> The following is broken on master but works here:

Confirmed. The resulting `-test-fhsenv-rootfs` folder structure seems better with profile.d than only with profile.

I did a stupid `rg 'etc/profile' -C1000 | rg lvm2` and didn't get any matches. Not a proof, but at least an indication.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
