From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: warn about changing storageDriver and remove `devicemapper` value
Date: Thu, 14 Dec 2023 15:42:57 +0000
Message-ID: <268979.r1782109383@nixpkgs.nixlore.dev>
In-Reply-To: <268979@nixpkgs.nixlore.dev>
References: <268979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268979#pullrequestreview-1782109383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We should also remove devicemapper as this got disabled with 23 https://docs.docker.com/engine/deprecated/#device-mapper-storage-driver
