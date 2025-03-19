From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Wed, 19 Mar 2025 05:37:28 +0000
Message-ID: <369283.c2735392843@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2735392843
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the case of GitHub archives, the extracted content is the same, and the tarball hash change is result from the hash instability of the tarball packing each time the tarball is generated.

BTW I switched to `fetchzip` anyway. Think it would be fairly reasonable to ask Typst Universe people to not change timestamps of packed sources, and `fetchzip` would address this
