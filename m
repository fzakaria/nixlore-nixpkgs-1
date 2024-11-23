From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: 1.11.85 -> 1.11.86
Date: Sat, 23 Nov 2024 11:27:57 +0000
Message-ID: <357842.r2456391628@nixpkgs.nixlore.dev>
In-Reply-To: <357842@nixpkgs.nixlore.dev>
References: <357842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357842#pullrequestreview-2456391628
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The default electron in release-24.05 is v31 though (not v33). So I think this PR should change `electron = electron_32` to `electron = electron_33` so that we can safely backport it.
