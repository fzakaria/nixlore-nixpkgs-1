From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.flaxlib: fix build
Date: Sun, 19 Jan 2025 10:22:03 +0000
Message-ID: <373159.c2600797715@nixpkgs.nixlore.dev>
In-Reply-To: <373159@nixpkgs.nixlore.dev>
References: <373159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373159#issuecomment-2600797715
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Not at all. The reason why pyo3 disable python 3.13 is that some of API was unstable. PYO3_USE_ABI3_FORWARD_COMPATIBILITY only enable stable API and as you can see It pass compile so there won't be any problem.
