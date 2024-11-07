From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.pkgs.pulumi segmentation fault
Date: Thu, 07 Nov 2024 05:34:14 +0000
Message-ID: <351751.c2461354858@nixpkgs.nixlore.dev>
In-Reply-To: <351751@nixpkgs.nixlore.dev>
References: <351751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351751#issuecomment-2461354858
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using git bisect (skipping many commits that needed rebuilds of dependencies), I found that the first bad commit was 7cdaa0b80c9da64b2acb6cc8e8f73d2f4489aaeb.
It looks like the issue is with the protobuf version.
