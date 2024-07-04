From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer: 1.3.2 -> 1.3.3
Date: Thu, 04 Jul 2024 17:33:48 +0000
Message-ID: <324415.r2159325589@nixpkgs.nixlore.dev>
In-Reply-To: <324415@nixpkgs.nixlore.dev>
References: <324415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324415#pullrequestreview-2159325589
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I verified the hashes manually. LGTM!

I also hope to backport this version bump. As Apptainer and SingularityCE receives security updates from time to time, it would make security update backporting easier if we backport all the non-major version bumps to the stable branch.

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
