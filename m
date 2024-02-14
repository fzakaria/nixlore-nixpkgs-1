From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanopb: 0.4.6 -> 0.4.8, cross-compilation support
Date: Wed, 14 Feb 2024 13:16:31 +0000
Message-ID: <288422.c1943749232@nixpkgs.nixlore.dev>
In-Reply-To: <288422@nixpkgs.nixlore.dev>
References: <288422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288422#issuecomment-1943749232
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through the process of updating `nanopb` to the latest version (`0.4.8`). This version removes the need for our patches. I also integrated the fixes for criterion's tests, so now `nixpkgs-review` passes without any overrides.
