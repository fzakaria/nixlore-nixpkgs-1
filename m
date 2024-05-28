From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Tue, 28 May 2024 14:07:43 +0000
Message-ID: <310138.r2082903683@nixpkgs.nixlore.dev>
In-Reply-To: <310138@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#pullrequestreview-2082903683
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff still LGTM.

Couple notes (not blockers):

- I would like to see update scripts
- What's up with Monado's `DRIVER_ULV2`? Does it just require an older version of the SDK?
- `stdenvNoCC` can be used in place of `stdenv` for most of the ultraleap packages.

Reviewed-by: Pandapip1 <Pandapip1@users.noreply.github.com>
