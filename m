From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chntpw: patch to build with gcc14
Date: Wed, 08 Jan 2025 15:37:29 +0000
Message-ID: <370154.c2577981097@nixpkgs.nixlore.dev>
In-Reply-To: <370154@nixpkgs.nixlore.dev>
References: <370154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370154#issuecomment-2577981097
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucasew
I'm having a strange issue with my local build where the hash before and after the change doesn't work.
I checked the format of other packages and found that they included an id, so I included it.
Then, `nix run nixpkgs#nixpkgs-review -- pr --print-result 370154` passed.
Could you please review it again?
