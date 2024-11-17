From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qsv: 0.131.1 -> 0.138.0, build simplification
Date: Sun, 17 Nov 2024 22:34:47 +0000
Message-ID: <356504.c2481637531@nixpkgs.nixlore.dev>
In-Reply-To: <356504@nixpkgs.nixlore.dev>
References: <356504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356504#issuecomment-2481637531
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it worth utilizing the new `useFetchCargoVendor` option from #349360 to avoid vendoring the Cargo.lock here? I believe we are only vendoring it because of the git deps.
