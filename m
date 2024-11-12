From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch with XSA-464
Date: Tue, 12 Nov 2024 20:23:03 +0000
Message-ID: <355434.c2471510024@nixpkgs.nixlore.dev>
In-Reply-To: <355434@nixpkgs.nixlore.dev>
References: <355434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355434#issuecomment-2471510024
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I briefly discussed that concern with Alyssa a while back. Personally I'm okay with just a normal, in-line `fetchpatch`. It's not like there are too many XSAs applied at any one time anyway.
