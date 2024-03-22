From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_20: init at 2.20.5; nixVersions.unstable: 2.19 -> 2.20
Date: Fri, 22 Mar 2024 13:36:23 +0000
Message-ID: <285264.c2015117319@nixpkgs.nixlore.dev>
In-Reply-To: <285264@nixpkgs.nixlore.dev>
References: <285264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285264#issuecomment-2015117319
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually, we don't aim to backport `nixVersions.unstable` bump to stable.

Because unstable's Nix in stable _should be_ stable and too many people depend on unstable Nix thinking it's stable in general when it's not.

I have no strong feeling, but I'm not keeping the pieces if it breaks someone's production.
