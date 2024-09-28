From: "liyangau" <liyangau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deck: 1.40.2 -> 1.40.3
Date: Sat, 28 Sep 2024 15:44:13 +0000
Message-ID: <345095.c2380713865@nixpkgs.nixlore.dev>
In-Reply-To: <345095@nixpkgs.nixlore.dev>
References: <345095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345095#issuecomment-2380713865
X-GitHub-Login: liyangau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR. A couple changes that I was not aware of like the default formatter seems to be changed to the new rfc nixfmt. I remember failing the formatting test not long ago in a separate PR.

Anyway, should we worry about the failed OfBorg passthru test? I can build it successfully locally on my X86_64-linux machine.
