From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: enable modesetting by default on driver versions >= 535
Date: Thu, 18 Jul 2024 17:25:50 +0000
Message-ID: <326369.c2237125655@nixpkgs.nixlore.dev>
In-Reply-To: <326369@nixpkgs.nixlore.dev>
References: <326369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326369#issuecomment-2237125655
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will also indirectly make the experimental fbdev kernel param introduced in https://github.com/NixOS/nixpkgs/pull/324921 a default on driver versions >= 545, which may fix https://github.com/NixOS/nixpkgs/issues/302059

I can confirm that the fbdev kernel param fixed the issue. Since modesetting is always required (according to NixOS wiki) this PR should go through.
