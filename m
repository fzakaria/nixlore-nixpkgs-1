From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librandombytes: init at 20240318
Date: Thu, 13 Jun 2024 15:47:36 +0000
Message-ID: <317781.rc1638444210@nixpkgs.nixlore.dev>
In-Reply-To: <317781.patch.2bc864f50e5b@nixpkgs.nixlore.dev>
References: <317781@nixpkgs.nixlore.dev> <317781.patch.2bc864f50e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317781#discussion_r1638444210
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librandombytes/environment-variable-tools.patch b/pkgs/by-name/li/librandombytes/environment-variable-tools.patch

patching the upstream `./configure` Python script to allow using standard environment variables ($CC, $RANLIB, $AR)
