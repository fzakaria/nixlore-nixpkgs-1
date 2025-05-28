From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: disable memlocking when building with PAM support
Date: Wed, 28 May 2025 07:12:47 +0000
Message-ID: <411653.c2915228527@nixpkgs.nixlore.dev>
In-Reply-To: <411653@nixpkgs.nixlore.dev>
References: <411653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411653#issuecomment-2915228527
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep I saw the patch but I preferred to wait until it lands in OpenSSH tree to be conservative.

> Should we target staging? I count 714 rebuilds not including the NixOS tests that will need to rerun.

Some OpenSSH upgrades landed directly in master so it should be fine, that's said I'm fine with rebasing against staging.
