From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparse: set llvm to llvm_14
Date: Thu, 30 Nov 2023 15:13:14 +0000
Message-ID: <271183.c1833973191@nixpkgs.nixlore.dev>
In-Reply-To: <271183@nixpkgs.nixlore.dev>
References: <271183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271183#issuecomment-1833973191
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note that current compiled form evaluates to same store path that was there before llvm update, so it should tick all the tested boxes, but nominally nixos-review does not pass due to missing log that is not in the caches
