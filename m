From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnvidia-container: 1.9.0 -> 1.16.2
Date: Fri, 11 Oct 2024 11:26:46 +0000
Message-ID: <347867.rc1796820737@nixpkgs.nixlore.dev>
In-Reply-To: <347867.rc1796703939@nixpkgs.nixlore.dev>
References: <347867@nixpkgs.nixlore.dev> <347867.rc1796703939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347867#discussion_r1796820737
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnvidia-container/fix-library-resolving.patch b/pkgs/by-name/li/libnvidia-container/fix-library-resolving.patch

I don't think it would. But I think it's correct that it doesn't. On non NixOS-systems, we'd probably don't want the impurities caused by this neither, right?
