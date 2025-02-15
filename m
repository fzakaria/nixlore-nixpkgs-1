From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Canaille: Web frontend not configurable, CLI crashes
Date: Sat, 15 Feb 2025 17:05:33 +0000
Message-ID: <377713.c2661006160@nixpkgs.nixlore.dev>
In-Reply-To: <377713@nixpkgs.nixlore.dev>
References: <377713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377713#issuecomment-2661006160
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't reproduce this. The provided configuration is incomplete (you have to set a `SERVER_NAME` for example) and it's not clear how the CLI was called to produce the provided stack trace. Running a few basic commands works for me currently.
