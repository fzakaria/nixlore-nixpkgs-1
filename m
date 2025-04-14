From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stub-ld: disable 32-bit stub ld on 64-bit systems
Date: Mon, 14 Apr 2025 06:18:37 +0000
Message-ID: <398449.c2800585057@nixpkgs.nixlore.dev>
In-Reply-To: <398449@nixpkgs.nixlore.dev>
References: <398449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398449#issuecomment-2800585057
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, when keeping the same `system`, I expect the costs will be negligible in all respects.  While using `pkgsStatic` isn't completely free either, it already gets pulled e.g. by `modules/security/wrappers`.
