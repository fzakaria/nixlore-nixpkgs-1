From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: implement overriding
Date: Fri, 02 May 2025 18:22:59 +0000
Message-ID: <358977.r2812645484@nixpkgs.nixlore.dev>
In-Reply-To: <358977@nixpkgs.nixlore.dev>
References: <358977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358977#pullrequestreview-2812645484
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I strongly agree with @ShamrockLee technical direction that implementing overriding with [`lib.extendMkDerivation`](https://noogle.dev/f/lib/extendMkDerivation) is the right way to go.
