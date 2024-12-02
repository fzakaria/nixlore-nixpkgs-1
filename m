From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: Populate `$out/lib/jvm`
Date: Mon, 02 Dec 2024 02:37:35 +0000
Message-ID: <312887.rc1865144228@nixpkgs.nixlore.dev>
In-Reply-To: <312887.patch.b07af52964f4@nixpkgs.nixlore.dev>
References: <312887@nixpkgs.nixlore.dev> <312887.patch.b07af52964f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312887#discussion_r1865144228
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hookLibJvm/package.nix b/pkgs/by-name/ho/hookLibJvm/package.nix

Non-blocking: I'm not completely sold on the name. Maybe `installLibJvmHook`, `linkLibJvmHook`, or similar? What this hook does is not very clear.
