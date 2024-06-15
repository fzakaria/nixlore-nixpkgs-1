From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {influxdb, influxdb2}: update to fix build on Rust 1.78
Date: Sat, 15 Jun 2024 21:09:00 +0000
Message-ID: <319969.rc1641519972@nixpkgs.nixlore.dev>
In-Reply-To: <319969.patch.541458b4644b@nixpkgs.nixlore.dev>
References: <319969@nixpkgs.nixlore.dev> <319969.patch.541458b4644b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319969#discussion_r1641519972
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb2/no-deny-warnings.patch b/pkgs/servers/nosql/influxdb2/no-deny-warnings.patch
> @@ -1,10 +0,0 @@
> -diff --git a/flux/src/lib.rs b/flux/src/lib.rs
> -index 3fdf4071..a4c02277 100644
> ---- a/flux/src/lib.rs
> -+++ b/flux/src/lib.rs
> -@@ -1,5 +1,3 @@
> --#![cfg_attr(feature = "strict", deny(warnings, missing_docs))]

Side question: should/Could we perhaps use `--cap-lints warn` by default for rust crates in nixpkgs?
