From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: disable DirectFB
Date: Mon, 10 Mar 2025 16:55:41 +0000
Message-ID: <387419.r2671650994@nixpkgs.nixlore.dev>
In-Reply-To: <387419@nixpkgs.nixlore.dev>
References: <387419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387419#pullrequestreview-2671650994
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good and ofborg is happy. This is also one of the few paths in which SDL1 causes mass-rebuilds (sdl -> directfb -> gst -> gtk -> ...) and i am happy to have less things pull in SDL1. Good work!

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
