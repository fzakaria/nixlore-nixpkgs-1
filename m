From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: add rocm version
Date: Wed, 24 Jul 2024 13:10:15 +0000
Message-ID: <326273.c2247885467@nixpkgs.nixlore.dev>
In-Reply-To: <326273@nixpkgs.nixlore.dev>
References: <326273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326273#issuecomment-2247885467
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why we expose rocm but not cuda? Is there a specific reason for this?

No particular reason, but since I only have AMD GPUs, that's why I added rocm. Anyway, adding a cuda package won't be particularly useful because it won't be built by hydra.
