From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: 0.0.3471 -> 0.0.3515
Date: Fri, 02 Feb 2024 16:31:55 +0000
Message-ID: <285692.c1924220023@nixpkgs.nixlore.dev>
In-Reply-To: <285692@nixpkgs.nixlore.dev>
References: <285692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285692#issuecomment-1924220023
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've attempted to see if Darwin would work, but it gets some ominous LIBTOOL issue. Possibly something to do with the default toolchain that bazel is using there.

  * https://logs.ofborg.org/?key=nixos/nixpkgs.285692&attempt_id=8d03840e-f5ed-4bc5-8a37-5c69ce12da77
  * https://logs.ofborg.org/?key=nixos/nixpkgs.285692&attempt_id=6104eda3-10a9-4fe5-924e-564c7366cada
 
I suppose bazel/nix folks work on that separately, so for now, let's keep Darwin-Build disabled (  @aherrmann, you are working on bazel related things, right ? Is this expected, or could there be an easy workaround ? )
