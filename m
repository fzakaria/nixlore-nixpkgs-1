From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: novops gets built twice
Date: Mon, 26 Aug 2024 15:04:53 +0000
Message-ID: <337466.c2310438693@nixpkgs.nixlore.dev>
In-Reply-To: <337466@nixpkgs.nixlore.dev>
References: <337466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337466#issuecomment-2310438693
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargo rebuilds when running the tests ? looks wasteful, is there anywhere I could read about it ? I would think it's because of a specific configuration for tests. @PierreBeucher does that raise any idea ?
the package does have tests so I hope we can keep them.
