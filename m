From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fiona: 1.9.6 -> 1.10.0
Date: Wed, 04 Sep 2024 09:01:24 +0000
Message-ID: <339443.c2328306579@nixpkgs.nixlore.dev>
In-Reply-To: <339443@nixpkgs.nixlore.dev>
References: <339443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339443#issuecomment-2328306579
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 339443` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

All failures here are caused by upstream dependency `aws-sdk-cpp` which is currently failing on `x86_64-darwin`.
