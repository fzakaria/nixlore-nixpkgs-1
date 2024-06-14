From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: limit threads used for compression step
Date: Fri, 14 Jun 2024 18:29:13 +0000
Message-ID: <319870.c2168553848@nixpkgs.nixlore.dev>
In-Reply-To: <319870@nixpkgs.nixlore.dev>
References: <319870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319870#issuecomment-2168553848
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this check `enableParallelInstalling`, and if disabled, serially run `fd`? i don't really see it documented anywhere in what situations it should be checked.
