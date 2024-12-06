From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_19: 19.1.4 -> 19.1.5
Date: Fri, 06 Dec 2024 05:04:50 +0000
Message-ID: <361678.c2522152992@nixpkgs.nixlore.dev>
In-Reply-To: <361678@nixpkgs.nixlore.dev>
References: <361678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361678#issuecomment-2522152992
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That backport doesn't quite look right, shouldn't that be a staging backport?

the backport is fine. on master this is also fine but there are changes in staging-next that makes llvm-19 the default for rustc, linux and darwin which results in a mass rebuild. see: https://github.com/NixOS/nixpkgs/pull/361678#issuecomment-2517400137
