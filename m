From: "undefined-moe" <undefined-moe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esbuild update broke rust-analyzer vs code plugin
Date: Thu, 11 Jul 2024 10:07:59 +0000
Message-ID: <326264.c2222540142@nixpkgs.nixlore.dev>
In-Reply-To: <326264@nixpkgs.nixlore.dev>
References: <326264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326264#issuecomment-2222540142
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed it's related to esbuild's different bundling behavior in 0.22 (https://github.com/evanw/esbuild/blob/main/CHANGELOG.md#0220)
While 0.23 reverts this change, i think bumping version for esbuild are likely going to solve this issue.
