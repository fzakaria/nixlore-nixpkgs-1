From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.shfmt: init
Date: Fri, 07 Mar 2025 23:42:03 +0000
Message-ID: <385939.rc1985847030@nixpkgs.nixlore.dev>
In-Reply-To: <385939.patch.6f52f21ad2ca@nixpkgs.nixlore.dev>
References: <385939@nixpkgs.nixlore.dev> <385939.patch.6f52f21ad2ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385939#discussion_r1985847030
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/shfmt/tests.nix b/pkgs/build-support/testers/shfmt/tests.nix

consider also using "${path}" and derivations to prove those work too; maybe show that it goes off the rails with a .tar or something?
