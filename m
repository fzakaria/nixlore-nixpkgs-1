From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: 2.26.3 -> 2.26.4 [release-24.11]
Date: Thu, 26 Jun 2025 13:28:51 +0000
Message-ID: <420130.c3008504731@nixpkgs.nixlore.dev>
In-Reply-To: <420130@nixpkgs.nixlore.dev>
References: <420130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420130#issuecomment-3008504731
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix 2.26 is not supported per [upstream policy](https://nix.dev/manual/nix/latest/release-notes/). We only provide this update because of a serious vulnerability, in case some users are stuck in this version.
If the build problem manifests for real users, they should consider upgrading to Nix 2.28 first.
