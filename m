From: "mirh" <mirh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent update causes VLC to segfault
Date: Thu, 27 Jun 2024 10:55:39 +0000
Message-ID: <283083.c2194381260@nixpkgs.nixlore.dev>
In-Reply-To: <283083@nixpkgs.nixlore.dev>
References: <283083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283083#issuecomment-2194381260
X-GitHub-Login: mirh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#389 did a mistake by adding it to intel gpus.
It's only needed by the proprietary nvidia drivers.
