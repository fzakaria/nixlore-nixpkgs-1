From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scarab: Build on more platforms
Date: Sat, 28 Sep 2024 18:47:09 +0000
Message-ID: <345047.r2335392244@nixpkgs.nixlore.dev>
In-Reply-To: <345047@nixpkgs.nixlore.dev>
References: <345047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345047#pullrequestreview-2335392244
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Adding MacOS support would be good, but I'd want someone on MacOS to actually confirm that it works. 

Windows support is probably unnecessary here, and we should use `platforms.linux ++ platforms.darwin` instead.
