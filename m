From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.awsiotsdk: patch in correct version string
Date: Sat, 29 Mar 2025 04:26:59 +0000
Message-ID: <394143.r2727246745@nixpkgs.nixlore.dev>
In-Reply-To: <394143@nixpkgs.nixlore.dev>
References: <394143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394143#pullrequestreview-2727246745
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build with
```
/nix/store/1r78mr4ghlswpbg6kidrcywdwdyr9np0-stdenv-linux/setup: line 270: --replace-fail: command not found
```
