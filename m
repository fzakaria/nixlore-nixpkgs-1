From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nanobind: disable checks on x86_64-darwin
Date: Mon, 11 Nov 2024 12:19:21 +0000
Message-ID: <355084.c2468044377@nixpkgs.nixlore.dev>
In-Reply-To: <355084@nixpkgs.nixlore.dev>
References: <355084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355084#issuecomment-2468044377
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. This pull request was overkill then. The tensorflow dependency for the tests is optional and the tests run through without tensorflow just fine. I will open another merge request to fix this again.
