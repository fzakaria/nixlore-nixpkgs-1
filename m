From: "importantblimp" <importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrpp: 1.1.0 -> 1.2.1
Date: Sun, 29 Jun 2025 19:37:26 +0000
Message-ID: <420930.c3017021872@nixpkgs.nixlore.dev>
In-Reply-To: <420930@nixpkgs.nixlore.dev>
References: <420930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420930#issuecomment-3017021872
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Both 1.1.0 and 1.2.1 failed to run on macOS with:
> [ERROR] Glfw Error 65548: Cocoa: Regular windows do not have icons on macOS

What's the process here? Set `broken = stdenv.hostPlatform.isDarwin;`?
