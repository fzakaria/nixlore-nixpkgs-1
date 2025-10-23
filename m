From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Warpgate: init at 0.17.0
Date: Thu, 23 Oct 2025 07:05:10 +0000
Message-ID: <409821.rc2454125403@nixpkgs.nixlore.dev>
In-Reply-To: <409821.patch.16c01fbc4de6@nixpkgs.nixlore.dev>
References: <409821@nixpkgs.nixlore.dev> <409821.patch.16c01fbc4de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409821#discussion_r2454125403
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warpgate/package.nix b/pkgs/by-name/wa/warpgate/package.nix

SOURCE_DATE_EPOCH is set to a reasonable (deterministic, based on the inputs) value by stdenv. If it is only about determinism, we don't need to set this. If it needs to be 0, why does it need to be 0?
