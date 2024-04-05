From: "rafal1137" <rafal1137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etlegacy: refactor
Date: Fri, 05 Apr 2024 12:57:06 +0000
Message-ID: <296713.c2039740989@nixpkgs.nixlore.dev>
In-Reply-To: <296713@nixpkgs.nixlore.dev>
References: <296713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296713#issuecomment-2039740989
X-GitHub-Login: rafal1137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Just installed current version of etlegacy from nixpgks and noticed there are 2 diffrent etl and etlded binaries the one without `.arch` prefix and with them
> 
> Is that a problem? The non arch version is just a wrapper. https://github.com/NixOS/nixpkgs/pull/296713/files#diff-8d02616a7b0d001fe6baa69fa8e47281ab841736dc6d5f04768c7bcb6fe9a13fR96

Well some sort of symlink but why making extra entries.

@drupol As long install methods of pk3 is same there is nothing to change regarding it.
Yeah aarch64 for Linux and MacOS you need hardware for it or cross-compile it.
