From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.11] llvmPackages_19: 19.1.5 -> 19.1.6
Date: Wed, 18 Dec 2024 16:36:50 +0000
Message-ID: <366215.c2551788773@nixpkgs.nixlore.dev>
In-Reply-To: <366215@nixpkgs.nixlore.dev>
References: <366215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366215#issuecomment-2551788773
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Needs to target `staging-24.11` right?

should be ok on `release-24.11`. llvm-19 isn't the default compiler for anything. rust / linux uses 18 and darwin uses 16. on staging-next 19 is the default for everything.
