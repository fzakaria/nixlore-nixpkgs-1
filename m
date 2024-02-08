From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix aarch64-darwin
Date: Thu, 08 Feb 2024 14:56:07 +0000
Message-ID: <287255.rc1483109488@nixpkgs.nixlore.dev>
In-Reply-To: <287255.rc1483094029@nixpkgs.nixlore.dev>
References: <287255@nixpkgs.nixlore.dev> <287255.rc1483094029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287255#discussion_r1483109488
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/eigen/default.nix b/pkgs/development/libraries/eigen/default.nix

@cbourjau I retargeted the PR for staging because it's a _lot_ of rebuilds; if you need onnxruntime on aarch64-darwin working right now, you might have to submit a temporary hotfix (TM) for the `master`, doing essentially the ad hoc override much like the one you started with (only without fetchcontent)
