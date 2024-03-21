From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Thu, 21 Mar 2024 11:39:55 +0000
Message-ID: <297434.rc1533728843@nixpkgs.nixlore.dev>
In-Reply-To: <297434.patch.0849e0fe7a9c@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev> <297434.patch.0849e0fe7a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#discussion_r1533728843
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ly.nix b/nixos/tests/ly.nix
> @@ -0,0 +1,34 @@
> +import ./make-test-python.nix ({ lib, ... }:
> +
> +{
> +  name = "ly";
> +

Because of the stuck issue, please add a `globalTimeout` for the test. In my machine it arrives at network phase in about 8s but something around two minutes (120) should be fine if someone is running the test on a hard disk machine.
