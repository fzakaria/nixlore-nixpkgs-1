From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.composable_kernel: compress output
Date: Sat, 13 Apr 2024 14:59:09 +0000
Message-ID: <299589.c2053670151@nixpkgs.nixlore.dev>
In-Reply-To: <299589@nixpkgs.nixlore.dev>
References: <299589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299589#issuecomment-2053670151
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this looks good now. Landing this would be huge since it takes quite some time to build composable_kernel

As the author of this PR I think its ready too. 👍 I ran `nixpkgs-review` on it and manually tested if `torchWithRocm` still works.

(This PR is also a prerequisite for merging https://github.com/NixOS/nixpkgs/pull/298388 as is, because that PR simplifies the `rocblas` build in a way that would otherwise exceed the cache size limit as well.)
