From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add pipewire config
Date: Thu, 14 Dec 2023 06:12:08 +0000
Message-ID: <272534.c1855203372@nixpkgs.nixlore.dev>
In-Reply-To: <272534@nixpkgs.nixlore.dev>
References: <272534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272534#issuecomment-1855203372
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is definitely not the way to do this. The default config should not be symlinked, and using it as default option values resurfaces all the issues that led to the previous version of this being removed.
