From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chicken: 5.3.0 -> 5.4.0
Date: Thu, 18 Jul 2024 19:20:15 +0000
Message-ID: <328009.c2237362059@nixpkgs.nixlore.dev>
In-Reply-To: <328009@nixpkgs.nixlore.dev>
References: <328009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328009#issuecomment-2237362059
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Math egg fixed as well; for some reason `define-values` was no longer being imported. IDK how it was provided before, but now I made sure it is always brought in from `chicken.base`
