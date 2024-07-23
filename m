From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Tue, 23 Jul 2024 14:23:21 +0000
Message-ID: <303758.r2194150683@nixpkgs.nixlore.dev>
In-Reply-To: <303758@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#pullrequestreview-2194150683
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-consider what belongs to build time and run time.
Is a NixOS module missing for this 'service'?

Alter values of write references for the nix store that should refer to host file system. (Such as `pid`, `logs`, etc.)

> -DGVM_LOG_DIR=/var/log/gvm

This makes sense as a default value. (Likely upstream sets it already.)
