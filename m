From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use zig from buildPackages
Date: Sat, 29 Jun 2024 16:11:43 +0000
Message-ID: <323395.c2198247880@nixpkgs.nixlore.dev>
In-Reply-To: <323395@nixpkgs.nixlore.dev>
References: <323395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323395#issuecomment-2198247880
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this the right way to fix this or is it a sign that splicing is broken? I thought this should happen by virtue of zig appearing in the nativeBuildInputs of the packages that need it. cc @Ericson2314 who knows about this sort of thing.
