From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: NVCC aarch64 intrinsics are unsupported
Date: Wed, 01 Nov 2023 04:03:14 +0000
Message-ID: <264599.c1788373339@nixpkgs.nixlore.dev>
In-Reply-To: <264599@nixpkgs.nixlore.dev>
References: <264599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264599#issuecomment-1788373339
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 this is a blocker for a number of tasks I'm working on -- is it okay if we do them in parallel?

Here's the list of tasks to get them to consider the patch:

- [x] Email the source ware administrators to have them create an account on Bugzilla for me.
- [x] Set up account and post bug report of observed breakage with NVCC.
  - Added a comment to <https://sourceware.org/bugzilla/show_bug.cgi?id=30909#c2>
- [x] ~~Email the patch which references the bug report.~~
  - Upstream doesn't intend to fix this.

EDIT: Updated with status of tasks and note that upstream doesn't intend to fix this.
