From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_18: 18.1.7 -> 18.1.8
Date: Wed, 19 Jun 2024 03:51:45 +0000
Message-ID: <320911.c2177553618@nixpkgs.nixlore.dev>
In-Reply-To: <320911@nixpkgs.nixlore.dev>
References: <320911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320911#issuecomment-2177553618
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should be backported into release-24.05. probably not many rebuilds on that branch as looks like rust just moved to llvm18 on master causing many of the rebuilds
