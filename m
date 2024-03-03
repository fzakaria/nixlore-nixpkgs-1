From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: find build/test targets with `go list`
Date: Sun, 03 Mar 2024 13:53:26 +0000
Message-ID: <284568.c1975171717@nixpkgs.nixlore.dev>
In-Reply-To: <284568@nixpkgs.nixlore.dev>
References: <284568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284568#issuecomment-1975171717
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW given what I've learned in https://github.com/NixOS/nixpkgs/pull/292997 I'm wondering if there's any case where you actually want `subPackages` to be set automatically.
