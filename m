From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knock: init at 0.8
Date: Tue, 03 Dec 2024 18:03:42 +0000
Message-ID: <356740.rc1868182709@nixpkgs.nixlore.dev>
In-Reply-To: <356740.r2476447483@nixpkgs.nixlore.dev>
References: <356740@nixpkgs.nixlore.dev> <356740.r2476447483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356740#discussion_r1868182709
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knock/makefile_destination_files.patch b/pkgs/by-name/kn/knock/makefile_destination_files.patch

This patch does quite a bit more than just moving the output destination. You can probably accomplish the same result with `substituteInPlace` in the postPatch phase.
