From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] coredns: 1.11.3 -> 1.12.2
Date: Fri, 11 Jul 2025 11:55:02 +0000
Message-ID: <416006.c3062004878@nixpkgs.nixlore.dev>
In-Reply-To: <416006@nixpkgs.nixlore.dev>
References: <416006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416006#issuecomment-3062004878
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please have a look at #424296. It would be nice to ensure that the tests actually cover this package. Alternatively/also, we should maybe consider writing standalone tests for coredns (without depending on kubernetes).
