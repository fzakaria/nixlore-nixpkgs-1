From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: 0.8.2 -> 0.9.1, libaom: remove butteraugli support
Date: Sun, 21 Jan 2024 07:43:38 +0000
Message-ID: <282472.r1835238853@nixpkgs.nixlore.dev>
In-Reply-To: <282472@nixpkgs.nixlore.dev>
References: <282472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282472#pullrequestreview-1835238853
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR for the removal has some more info: https://github.com/libjxl/libjxl/pull/2576

I don't find it likely libaom will ever enable butteraugli via some other api, and the feature never worked at 10bits which limited its usefulness anyways
