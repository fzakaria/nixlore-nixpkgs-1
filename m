From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trakkr: init at 0.1.7
Date: Thu, 17 Apr 2025 11:57:07 +0000
Message-ID: <386708.c2812637932@nixpkgs.nixlore.dev>
In-Reply-To: <386708@nixpkgs.nixlore.dev>
References: <386708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386708#issuecomment-2812637932
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a 2 bugs to fix. One is the start script not passing it's args to Trakkr and another one is setting a full path to `bash` as `/usr/bin/env bash` is not available when using `nix bundle` (I'd like to make a portable build for other distros, you need to `--no-sandbox` the program but better than nothing).
