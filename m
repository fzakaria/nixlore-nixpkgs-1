From: "bakerboy448" <bakerboy448@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Tue, 20 May 2025 16:00:08 +0000
Message-ID: <384974.c2895030935@nixpkgs.nixlore.dev>
In-Reply-To: <384974@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#issuecomment-2895030935
X-GitHub-Login: bakerboy448
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are 100% proven issues with not using the bundled ffprobe - specific around DTS audio.

> but I can't find a repo for it, nor evidence that it is a fork or compiled with unusual options

You didn't look very hard at all. It clearly is a Servarr built item as noted in the build source.

https://github.com/Servarr/FFmpeg
