From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcloud crashes Segmentation fault
Date: Thu, 10 Apr 2025 10:04:48 +0000
Message-ID: <397617.c2792228730@nixpkgs.nixlore.dev>
In-Reply-To: <397617@nixpkgs.nixlore.dev>
References: <397617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397617#issuecomment-2792228730
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~24.11 is no longer supported, I don't think the channels are still advancing for that release, so even if we backport the fix to the release branch, it won't end up on user's machines.~

~The only fix here is to upgrade to a supported version of nixos.~

Edit: I mixed up the version numbers, let's go ahead and backport.
