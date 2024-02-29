From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Yuzu: Only compile with -msse4.1 if on x64
Date: Thu, 29 Feb 2024 10:57:21 +0000
Message-ID: <292167.c1970887526@nixpkgs.nixlore.dev>
In-Reply-To: <292167@nixpkgs.nixlore.dev>
References: <292167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292167#issuecomment-1970887526
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why? Yuzu is beeing compiled to be ran on `targetPlatform` right? If you compile from a host with sse for a target that does not have it that would break? Or am I misunderstanding what `hostPlatform` and `targetPlatform` mean here?
