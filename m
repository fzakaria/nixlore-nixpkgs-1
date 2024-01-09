From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: pack test assets in linkFarm
Date: Tue, 09 Jan 2024 22:20:16 +0000
Message-ID: <274838.c1883893377@nixpkgs.nixlore.dev>
In-Reply-To: <274838@nixpkgs.nixlore.dev>
References: <274838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274838#issuecomment-1883893377
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python310Packages.tokenizers python310Packages.tokenizers.passthru.tests python311Packages.tokenizers python311Packages.tokenizers.passthru.tests
