From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lmdb: 0.9.31 -> 0.9.32
Date: Tue, 30 Jan 2024 07:44:08 +0000
Message-ID: <284942.c1916247252@nixpkgs.nixlore.dev>
In-Reply-To: <284942@nixpkgs.nixlore.dev>
References: <284942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284942#issuecomment-1916247252
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds all safe to merge, but let's test at least something across platforms:
@ofBorg build knot-resolver
