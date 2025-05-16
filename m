From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udevCheckHook: init
Date: Fri, 16 May 2025 14:01:44 +0000
Message-ID: <407629.c2886814368@nixpkgs.nixlore.dev>
In-Reply-To: <407629@nixpkgs.nixlore.dev>
References: <407629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407629#issuecomment-2886814368
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah. But these hooks are also really not very discoverable

How about a follow-up treewide that adds the hook to all packages with udev output? `nix-locate` can trivially find all packages with udev output.
