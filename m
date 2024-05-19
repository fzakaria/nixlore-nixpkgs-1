From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-scarlett-gui: fix path of alsactl
Date: Sun, 19 May 2024 18:47:20 +0000
Message-ID: <312526.r2065127902@nixpkgs.nixlore.dev>
In-Reply-To: <312526@nixpkgs.nixlore.dev>
References: <312526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312526#pullrequestreview-2065127902
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Our of four changes, only one is mentioned in the MR description; I'm not saying they're bad choices, but lack of documentation for the reasoning behind changes becomes a burden over time.

I think it would also be a gift to future maintainers if you documented that the reason you're confident that just using the bare call to `alsactl` will work is because you know the wrapper will guarante that it is in the path.

Reviewed-by: mdorman <mdorman@users.noreply.github.com>
