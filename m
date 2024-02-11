From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] ansible_2_15: 2.15.5 -> 2.15.9
Date: Sun, 11 Feb 2024 10:13:32 +0000
Message-ID: <287886.c1937515644@nixpkgs.nixlore.dev>
In-Reply-To: <287886@nixpkgs.nixlore.dev>
References: <287886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287886#issuecomment-1937515644
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `master` `ansible_2_15` is defined in `all-packages.nix`, cherry picking it would have required to deal with the conflict resolution to end up with a change that is entirely managed manually like I did here. Also `ansible_2_15` is the default `ansible` on 23.11, it is not the case on `master`, more things are likely to be impacted by the bump.

I can still add the cherry pick info if you feel it would be best.
