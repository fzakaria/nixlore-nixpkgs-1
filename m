From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.gpgme: fix build
Date: Tue, 06 Feb 2024 12:01:18 +0000
Message-ID: <281135.c1929372474@nixpkgs.nixlore.dev>
In-Reply-To: <281135@nixpkgs.nixlore.dev>
References: <281135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281135#issuecomment-1929372474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I know but we need this change anyway and leaving it here in limbo is also not great. I can try to find it in the dependency chain and try to avoid it.

Technically pbr is only broken for the functions that use distutils.
