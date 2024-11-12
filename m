From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch with XSA-464
Date: Tue, 12 Nov 2024 20:27:16 +0000
Message-ID: <355434.c2471517282@nixpkgs.nixlore.dev>
In-Reply-To: <355434@nixpkgs.nixlore.dev>
References: <355434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355434#issuecomment-2471517282
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even just `fetchurl` should be okay, since they’re released canonically as patch files rather than that being a generated forge thing that could change format. (A point Alyssa has made to me.)
