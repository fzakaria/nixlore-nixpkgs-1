From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: Fix spam-filter missing from `/etc`
Date: Thu, 17 Jul 2025 18:18:27 +0000
Message-ID: <422909.c3085007887@nixpkgs.nixlore.dev>
In-Reply-To: <422909@nixpkgs.nixlore.dev>
References: <422909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422909#issuecomment-3085007887
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a reply concerning asn.urls, `file:///` URLs are supported, so technically if people prefer that they can also use nix to pull the ASN IPs. As these are not under free licenses usually, we of course put them into the default package.
Maybe I'll add in a follow up PR the option for people to use `file:///` links inside the filter list that is shipped by nix, but I think for this PR we are good as is (as it's only repairing the previous state)

https://github.com/stalwartlabs/stalwart/discussions/1770#discussioncomment-13791926
