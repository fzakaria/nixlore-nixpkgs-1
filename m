From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxml2: add zlib support option
Date: Mon, 24 Feb 2025 15:25:55 +0000
Message-ID: <384768.rc1967871302@nixpkgs.nixlore.dev>
In-Reply-To: <384768.patch.b7a8a56b87cc@nixpkgs.nixlore.dev>
References: <384768@nixpkgs.nixlore.dev> <384768.patch.b7a8a56b87cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384768#discussion_r1967871302
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dia/package.nix b/pkgs/by-name/di/dia/package.nix

This is fine with me as a temporary workaround but it needs to be reported upstream so that dia can fix it before the feature is removed.

Also, we should check if there is not already another libxml2 instance so that symbols do not clash.
