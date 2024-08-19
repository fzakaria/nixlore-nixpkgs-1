From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Mon, 19 Aug 2024 19:49:28 +0000
Message-ID: <334715.c2297324848@nixpkgs.nixlore.dev>
In-Reply-To: <334715@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715#issuecomment-2297324848
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we need to exclude two more tests on Darwin: `test_rate_limit_ainvoke` and `test_rate_limit_astream` due to comparisons with magic numbers.
