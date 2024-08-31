From: "Cal-Nine" <Cal-Nine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Krita GUI too small and glitchy
Date: Sat, 31 Aug 2024 06:18:16 +0000
Message-ID: <338504.c2322792842@nixpkgs.nixlore.dev>
In-Reply-To: <338504@nixpkgs.nixlore.dev>
References: <338504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338504#issuecomment-2322792842
X-GitHub-Login: Cal-Nine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QT_SCALE_FACTOR=2 doubles the UI size, multiplying with Plasma Global Scaling.

I did realise, however, that the issue only occurs when my monitors are both set to a DIFFERENT global scaling.
