From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildpack: moved to by-name and modernized derivation
Date: Fri, 25 Oct 2024 03:05:19 +0000
Message-ID: <345645.r2394068326@nixpkgs.nixlore.dev>
In-Reply-To: <345645@nixpkgs.nixlore.dev>
References: <345645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345645#pullrequestreview-2394068326
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Lgtm, thank you for the package adoption!

One small thing that you may or may not want. There is a [superfluous use of `pname` here](https://github.com/NixOS/nixpkgs/issues/277994):
https://github.com/NixOS/nixpkgs/pull/345645/files#diff-fcb7260ae65dbabc0eb7b5ab07187e27982080019f10a7e04f7d2f760fa1edf5R17

Happy to merge this if you don't want to change this.

Reviewed-by: tomodachi94 <tomodachi94@users.noreply.github.com>
