From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel_7: 7.4.0 -> 7.4.1
Date: Thu, 14 Nov 2024 23:06:03 +0000
Message-ID: <355723.c2477586934@nixpkgs.nixlore.dev>
In-Reply-To: <355723@nixpkgs.nixlore.dev>
References: <355723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355723#issuecomment-2477586934
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR itself doesn't fix fcitx5-mozc build

Yeah, it looks like the problem is the patch from `buildBazelPackage`. It's just patch failure, so you just need to adjust and create a separate patch for `7.x.x`, but I guess you also need to add a version check to make sure the right patch gets applied to the right bazel version.
