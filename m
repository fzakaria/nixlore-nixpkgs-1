From: "Petingoso" <Petingoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.watchdog: 5.0.3 -> 6.0.0
Date: Fri, 10 Oct 2025 21:46:32 +0000
Message-ID: <370643.c3392398761@nixpkgs.nixlore.dev>
In-Reply-To: <370643@nixpkgs.nixlore.dev>
References: <370643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370643#issuecomment-3392398761
X-GitHub-Login: Petingoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

necro bump for posterity. My machine had only 1024 file descriptors available, temporarily upping them via `ulimit` fixed the build.
