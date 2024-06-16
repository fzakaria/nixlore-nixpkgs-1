From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: big opengl cleanups
Date: Sun, 16 Jun 2024 12:28:42 +0000
Message-ID: <320228.c2171511374@nixpkgs.nixlore.dev>
In-Reply-To: <320228@nixpkgs.nixlore.dev>
References: <320228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320228#issuecomment-2171511374
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hardware.drivers` is even worse, because it gives you absolutely no idea what "drivers" there are or why you should care. `graphics` is suboptimal, but `accelerators` is way too non-obvious.
