From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cupy: 13.0->13.2, patch to find libcudart-static
Date: Tue, 09 Jul 2024 16:55:48 +0000
Message-ID: <324672.c2218230413@nixpkgs.nixlore.dev>
In-Reply-To: <324672@nixpkgs.nixlore.dev>
References: <324672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324672#issuecomment-2218230413
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if I cherry-pick this commit onto 92e8eb20a490772790ddebe3cac2535810bea40f it builds successfully. So something changed in the past 6 days that broke this.
