From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua: 0.12.2 -> 0.12.3
Date: Wed, 28 Aug 2024 09:12:50 +0000
Message-ID: <337861.c2314773748@nixpkgs.nixlore.dev>
In-Reply-To: <337861@nixpkgs.nixlore.dev>
References: <337861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337861#issuecomment-2314773748
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Defelo 
We should probably take out the custom update script and just instruct maintainers to bump the extension manually. It's causing more problems than it's fixing. (e.g. there's only one commit instead of two)
