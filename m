From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: apply patches for CVE-2022-48174, CVE-2023-42366, CVE-2023-42363, CVE-2023-42364 and CVE-2023-42365
Date: Mon, 19 Aug 2024 08:22:36 +0000
Message-ID: <334899.c2295963272@nixpkgs.nixlore.dev>
In-Reply-To: <334899@nixpkgs.nixlore.dev>
References: <334899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334899#issuecomment-2295963272
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First bisection and retried reverting this atop 8a3354191c0d7144db9756a74755672387b702ba.  Maybe it's impure, like depending on host's busybox or something.  (and multiple attempts on every failing step)
