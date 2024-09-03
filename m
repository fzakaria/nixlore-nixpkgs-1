From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: servo at 0-unstable-2024-09-09
Date: Tue, 03 Sep 2024 19:45:45 +0000
Message-ID: <337781.c2327300882@nixpkgs.nixlore.dev>
In-Reply-To: <337781@nixpkgs.nixlore.dev>
References: <337781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337781#issuecomment-2327300882
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does this need a very old llvm version instead of using llvmPackages (which defaults to 18)? I was able to build servo without that requirement via cargo.
