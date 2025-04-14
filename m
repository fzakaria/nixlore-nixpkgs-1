From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dns-root-data: update root.key
Date: Mon, 14 Apr 2025 18:20:26 +0000
Message-ID: <398552.r2765212483@nixpkgs.nixlore.dev>
In-Reply-To: <398552@nixpkgs.nixlore.dev>
References: <398552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398552#pullrequestreview-2765212483
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I rechecked the data with what a validating resolver returns.

Nit:  I don't think TTL really matters in this file we provide and two days is generally excessive, but the root zone uses the old TTL of two days here and I'm not sure why differ (and have one day).

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
