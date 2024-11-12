From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch with XSA-464
Date: Tue, 12 Nov 2024 14:18:49 +0000
Message-ID: <355434.c2470660669@nixpkgs.nixlore.dev>
In-Reply-To: <355434@nixpkgs.nixlore.dev>
References: <355434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355434#issuecomment-2470660669
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

464 is easy to get in without problems but we still have to pull 463 in, as our builder is searching for `https://xenbits.xen.org/xsa/xsa${id}.patch` but `xsa463.patch` does not exist that way.

See https://xenbits.xen.org/xsa/advisory-463.html
