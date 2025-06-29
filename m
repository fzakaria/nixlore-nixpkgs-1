From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wyoming/faster-whisper: fix eval
Date: Sun, 29 Jun 2025 20:52:05 +0000
Message-ID: <421107.c3017102528@nixpkgs.nixlore.dev>
In-Reply-To: <421107@nixpkgs.nixlore.dev>
References: <421107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421107#issuecomment-3017102528
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested against my nixos-25.05 server and it evaluated fine. I did not enable transformers, because the package there does not support it and I'm too tired to overlay that right now.
