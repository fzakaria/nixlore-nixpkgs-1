From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: 51.15 -> 51.17
Date: Fri, 20 Dec 2024 03:35:28 +0000
Message-ID: <365397.c2556220777@nixpkgs.nixlore.dev>
In-Reply-To: <365397@nixpkgs.nixlore.dev>
References: <365397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365397#issuecomment-2556220777
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Brisingr05 for your suggestion and @LordGrimmauld for reaching out to TheEvilSkeleton to get a clearer view about how us packaging `bottles` stand with upstream!

To ensure our users are aware of the unofficial nature of this package and to avoid burdening upstream with issues caused by our packaging, I have done the following:
- Restored the popup warning informing that the package is unsupported and to report issues to nixpkgs.
- Added a warning when run in a terminal.
- Redirected "Report an Issue" to `nixpkgs` issue tracker.
- Added `removeWarningPopup`, which default to false. This provides an opt-in option for removing the popup warning.
