From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.buildFHSEnv.libtinfo: init
Date: Tue, 09 Jan 2024 18:30:57 +0000
Message-ID: <279844.rc1446459128@nixpkgs.nixlore.dev>
In-Reply-To: <279844.r1811760375@nixpkgs.nixlore.dev>
References: <279844@nixpkgs.nixlore.dev> <279844.r1811760375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279844#discussion_r1446459128
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/buildFHSEnv/liblzma/libxml2.so b/pkgs/test/buildFHSEnv/liblzma/libxml2.so

We won't have MiB or even hundreds of KiB of binary data inside the nixpkgs tree. Please fetch these from wherever you got them from using a regular fetcher.
