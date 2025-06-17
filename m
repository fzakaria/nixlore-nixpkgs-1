From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapserver: fix python package install
Date: Tue, 17 Jun 2025 14:28:24 +0000
Message-ID: <408911.c2980606659@nixpkgs.nixlore.dev>
In-Reply-To: <408911@nixpkgs.nixlore.dev>
References: <408911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408911#issuecomment-2980606659
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Zaczero , unfortunately, Darwin builds are broken by this PR:

https://hydra.nixos.org/job/nixpkgs/trunk/mapserver.x86_64-darwin/all

Are you able to provide a fix ? Thanks.
