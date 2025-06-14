From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvim-treesitter grammars updater: avoid silent fails
Date: Sat, 14 Jun 2025 23:05:27 +0000
Message-ID: <408463.c2973321472@nixpkgs.nixlore.dev>
In-Reply-To: <408463@nixpkgs.nixlore.dev>
References: <408463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408463#issuecomment-2973321472
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TLDR: Anything that we log using `logger` is pointless for the end user, because all they see is:

![image](https://github.com/user-attachments/assets/608dad73-626a-4e06-9122-38d2a085d473)

(just a lot of noise from nurl)
