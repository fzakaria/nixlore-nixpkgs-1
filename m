From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragmap: fix compilation issue
Date: Sun, 09 Feb 2025 23:18:34 +0000
Message-ID: <380749.c2646648418@nixpkgs.nixlore.dev>
In-Reply-To: <380749@nixpkgs.nixlore.dev>
References: <380749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380749#issuecomment-2646648418
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't look easy to fix... And upstream only tested it on x86_86, so I marked the other architectures as off-target. Also removed `wit lib` :)
