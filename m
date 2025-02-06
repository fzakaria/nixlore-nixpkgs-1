From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: add lsof dependency on darwin
Date: Thu, 06 Feb 2025 17:38:08 +0000
Message-ID: <375407.c2640559794@nixpkgs.nixlore.dev>
In-Reply-To: <375407@nixpkgs.nixlore.dev>
References: <375407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375407#issuecomment-2640559794
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unable to recreate the issue on my macbook.

@khaneliman Try with stopping your Tailscale instance however you are running it. It's likely returning early in the detection logic before it reaches out to `lsof` for pid detection.
