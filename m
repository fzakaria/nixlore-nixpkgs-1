From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.1.5 -> 5.2.0
Date: Wed, 18 Oct 2023 12:42:34 +0000
Message-ID: <261138.r1684964148@nixpkgs.nixlore.dev>
In-Reply-To: <261138@nixpkgs.nixlore.dev>
References: <261138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261138#pullrequestreview-1684964148
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. Could you please clean up the branch's commit history? e.g. make sure that the fixup commits are properly folded into the commit that they are fixing.
2. The amount of rebuilds means this needs to go through staging. Can you re-target this PR? That's probably due to the fftw patch.
