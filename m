From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lixPackageSets.lix_2_92`: init
Date: Fri, 28 Mar 2025 09:50:08 +0000
Message-ID: <393444.c2760756721@nixpkgs.nixlore.dev>
In-Reply-To: <393444@nixpkgs.nixlore.dev>
References: <393444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393444#issuecomment-2760756721
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, my fear is that we already had quite the number of reports and discovered we fixed things in 2.93 and we didn't release any 2.92.1, exposing nixpkgs users to 2.92.0 will probably lead to us needing to do the backport work.

My take is that:

- 2.92.0 can be merged but must not be stable
- I'd prefer not to expose it at all and concentrate efforts on stabilizing 2.93 in the anticipation of NixOS 25.05

A feature freeze is planned for the end of April.

This decision cannot be made by myself alone so I'd appreciate vibe check by @lf-
