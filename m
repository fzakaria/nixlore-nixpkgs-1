From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildEnv: builder.pl: use signature and move the `ignoreSingleFileOutputs` parameter after the collision-related ones
Date: Thu, 12 Dec 2024 05:57:05 +0000
Message-ID: <364203.rc1881426408@nixpkgs.nixlore.dev>
In-Reply-To: <364203.rc1880626758@nixpkgs.nixlore.dev>
References: <364203@nixpkgs.nixlore.dev> <364203.rc1880626758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364203#discussion_r1881426408
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
> @@ -1,6 +1,7 @@
>  #! @perl@ -w
>  
>  use strict;

Since Perl is at `5.40.0` on the stable branch, it should be safe to add such a requirement.
