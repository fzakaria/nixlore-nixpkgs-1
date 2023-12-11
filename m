From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix path to stubs in ukify
Date: Mon, 11 Dec 2023 21:54:15 +0000
Message-ID: <273535.r1776238849@nixpkgs.nixlore.dev>
In-Reply-To: <273535@nixpkgs.nixlore.dev>
References: <273535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273535#pullrequestreview-1776238849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just an idea: Should we scan meson.build for direct paths and fail the build if any are found?

Reviewed-by: SuperSandro2000 <SuperSandro2000@users.noreply.github.com>
