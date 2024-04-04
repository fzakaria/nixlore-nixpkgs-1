From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Thu, 04 Apr 2024 17:14:44 +0000
Message-ID: <300055.c2037760757@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2037760757
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to close this as the revert to 5.4.6 is now available in nixos-unstable and as such CVE-2024-3094 is mitigated (note that anyway the nixpkgs `xz` did not embed the backdoor payload).

AFAIK no concrete evidence regarding the compromise of the 5.4.6 release have been exposed despite various communities taking a closer at the source code and release tarballs since Friday. Reverting to older releases is not as easy as it may sound due to some ABI changes (and also performance regressions).

Progress of follow up actions from this incident can be done in dedicated pull-requests and/or issues. It will make things easier to track for everyone and, of course, we can re-open this if new information comes to light.
