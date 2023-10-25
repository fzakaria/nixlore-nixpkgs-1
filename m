From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Wed, 25 Oct 2023 14:52:58 +0000
Message-ID: <263048.rc1371906763@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1370919357@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1370919357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1371906763
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/0000-strip-and-replace-ptxas.patch b/pkgs/development/python-modules/openai-triton/0000-strip-and-replace-ptxas.patch

This is very good, thank you.
I'll see if I can use any of it in the current triton version to maybe make a better nix patch.
