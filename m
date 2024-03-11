From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages.anonymizer: init at 1.3.1; add me & osnyx to flyingcircus team
Date: Mon, 11 Mar 2024 13:11:59 +0000
Message-ID: <292533.c1988410455@nixpkgs.nixlore.dev>
In-Reply-To: <292533@nixpkgs.nixlore.dev>
References: <292533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292533#issuecomment-1988410455
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leona-ya seems like adding `llvm` for that to `nativeBuildInputs` is sufficient, seems to be working fine as well.

For the record, stdenv doesn't need extra configuration, when using JIT, there's already an LLVM stdenv passed into the extensions.
