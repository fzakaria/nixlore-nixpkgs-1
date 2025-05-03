From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LPCNet: drop
Date: Sat, 03 May 2025 18:57:42 +0000
Message-ID: <403914.c2848759020@nixpkgs.nixlore.dev>
In-Reply-To: <403914@nixpkgs.nixlore.dev>
References: <403914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403914#issuecomment-2848759020
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked trough nixpkgs (https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20lpcnet&type=code)

And `LPCNET` is not used anywhere. The closest thing is `lpcnetfreedv`, which fetches from the same repo, but it's not dependent on `LPCNet`

Furthermore, searching the entirety of GitHub itself for any usage of `LPCNet` (https://github.com/search?q=LPCNet%20language%3Anix&type=code&p=1) only shows results of nixpkgs forks
