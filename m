From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-24.11] orca-slicer: v2.3.0-rc -> v2.3.0
Date: Fri, 28 Mar 2025 15:10:27 +0000
Message-ID: <392957.c2761650489@nixpkgs.nixlore.dev>
In-Reply-To: <392957@nixpkgs.nixlore.dev>
References: <392957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392957#issuecomment-2761650489
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not against this backport.
About the blockers:
1. You can indeed backport `libnoise` too. Either in this PR, or in another one.
2. I would do the change on `master` first and backport it here.
