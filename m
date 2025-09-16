From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: use upstream launcher script
Date: Tue, 16 Sep 2025 21:04:49 +0000
Message-ID: <364094.c3300349399@nixpkgs.nixlore.dev>
In-Reply-To: <364094@nixpkgs.nixlore.dev>
References: <364094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364094#issuecomment-3300349399
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I tested your PR and indeed it fails as described.
After applying this PR as a patch, it started the compilation process, but failed at the wrong zulu directory.

After fixing the zulu directory `sweethome3d.application` started to build correctly.

So this PR does indeed fix the issue in your linked PR.
