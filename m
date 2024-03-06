From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Plasma 6.0.1
Date: Wed, 06 Mar 2024 08:17:03 +0000
Message-ID: <293690.c1980309423@nixpkgs.nixlore.dev>
In-Reply-To: <293690@nixpkgs.nixlore.dev>
References: <293690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293690#issuecomment-1980309423
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 15 packages failed to build:
>     * kdePackages.kwayland-integration

Is that really ok? This package contains plugins with Wayland backend for other libraries such as KWindowSystem
