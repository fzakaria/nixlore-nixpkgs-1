From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: udev-rules on latest `nixpkgs-unstable`
Date: Sat, 04 Jan 2025 20:25:35 +0000
Message-ID: <370915.c2571403253@nixpkgs.nixlore.dev>
In-Reply-To: <370915@nixpkgs.nixlore.dev>
References: <370915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370915#issuecomment-2571403253
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a PR which fixes the path to /usr/bin/cat, but I did not test if the udev rule checker passes. Could test the PR?
