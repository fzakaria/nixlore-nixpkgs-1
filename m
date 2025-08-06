From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karakeep: changing cache dir location away from nix store
Date: Wed, 06 Aug 2025 13:31:32 +0000
Message-ID: <416531.c3160194798@nixpkgs.nixlore.dev>
In-Reply-To: <416531@nixpkgs.nixlore.dev>
References: <416531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416531#issuecomment-3160194798
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased against master instead of basing on PR #412414, making this much easier to review. 

If you were previously replacing the module based on this PR you could use https://github.com/tetov/nixpkgs/tree/karakeep_combined_prs instead which includes #412414, #416531, #418146 & #426982.
