From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python311Packages.pyopencl seems broken
Date: Fri, 23 Aug 2024 08:22:44 +0000
Message-ID: <336722.c2306564059@nixpkgs.nixlore.dev>
In-Reply-To: <336722@nixpkgs.nixlore.dev>
References: <336722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336722#issuecomment-2306564059
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The culprit is the commit 88ba04a24d7fa03bc3e11f698c09b67efa08f6bb (a version bump).
