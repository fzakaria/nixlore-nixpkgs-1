From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] transmission_4-{qt,gtk}: fix darwin build, install darwin application bundle
Date: Fri, 22 Dec 2023 09:53:02 +0000
Message-ID: <271650.c1867476969@nixpkgs.nixlore.dev>
In-Reply-To: <271650@nixpkgs.nixlore.dev>
References: <271650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271650#issuecomment-1867476969
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilytrau what's the status of this PR? In https://github.com/NixOS/nixpkgs/pull/272837 we noticed even `transmission_4` fails on `x86_64-darwin` for all platforms: https://github.com/NixOS/nixpkgs/pull/272837#issuecomment-1867475555 . I also noticed that Darwin CI is not green here.
