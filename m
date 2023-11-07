From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scikit-survival: 0.21.0 -> 0.22.1; fix build
Date: Tue, 07 Nov 2023 15:38:13 +0000
Message-ID: <266019.c1798919506@nixpkgs.nixlore.dev>
In-Reply-To: <266019@nixpkgs.nixlore.dev>
References: <266019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266019#issuecomment-1798919506
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this is a significant error. We just need to add this test to disabledTests as a flaky one.

ok. i disabled it for darwin && aarch64 -- assuming it is deterministic and platform dependent as it passes aarch64 linux. waiting to see results from x64 darwin though after 7 hours build was still in the queue before last update.
