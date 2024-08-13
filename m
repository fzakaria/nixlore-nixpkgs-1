From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srcOnly: make the `-source` suffix optional
Date: Tue, 13 Aug 2024 14:02:53 +0000
Message-ID: <333900.c2286338917@nixpkgs.nixlore.dev>
In-Reply-To: <333900@nixpkgs.nixlore.dev>
References: <333900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333900#issuecomment-2286338917
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an oddly shaped derivation helper prior to this PR.

- attrset name presence or absence determines semantics
- attrset names not used are dropped on the floor
- drvAttrs if specified are overridden by the function
- installPhase does not run hooks
- xor behavior with name and pname/version

I'm on mobile reviewing this, so I haven't searched through nixpkgs, but I'm really struggling to see the use case for which this helper was created.
