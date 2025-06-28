From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: 1.26.0 -> 1.26.3
Date: Sat, 28 Jun 2025 01:31:22 +0000
Message-ID: <420649.c3014805492@nixpkgs.nixlore.dev>
In-Reply-To: <420649@nixpkgs.nixlore.dev>
References: <420649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420649#issuecomment-3014805492
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM, but please:
- rename both your commit and PR title to "gstreamer: 1.26.0 -> 1.26.3"
- Change the target branch to staging (because there's a lot of dependencies to gstreamer, see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging and https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-causing-mass-rebuilds)
