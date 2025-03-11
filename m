From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ducc0: 0.36.0 -> 0.37.1
Date: Tue, 11 Mar 2025 16:02:52 +0000
Message-ID: <388941.c2714896154@nixpkgs.nixlore.dev>
In-Reply-To: <388941@nixpkgs.nixlore.dev>
References: <388941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388941#issuecomment-2714896154
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have added two patches: one for the darwin problem and one for the nifty8 problem. On my x86_64-linux machine both ducc0 and nifty8 build and the tests run through.

@GaetanLepage could you rerun `nixpkgs-review` please? Highly appreciated :)

If this is successful, I will propose to @mreineck to create a new tag so that we do not need these two patch files in `nixpkgs`.
