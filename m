From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: 3.4.4 -> 3.4.5
Date: Wed, 19 Mar 2025 12:51:11 +0000
Message-ID: <390962.r2698309554@nixpkgs.nixlore.dev>
In-Reply-To: <390962@nixpkgs.nixlore.dev>
References: <390962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390962#pullrequestreview-2698309554
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not sure if there's some kind of flakiness in `knot-dns.tests.kea` (see aarch64-linux CI) or possibly elsewhere.  I built `knot-dns.tests` on x86_64 NixOS on this commit a few times (`--rebuild`) without any issue.

Either way, I see nothing worth blocking this PR.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
