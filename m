From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia-vaapi-driver: cleanup and 575 fix patches
Date: Thu, 29 May 2025 13:27:56 +0000
Message-ID: <411869.c2919397676@nixpkgs.nixlore.dev>
In-Reply-To: <411869@nixpkgs.nixlore.dev>
References: <411869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411869#issuecomment-2919397676
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or just bump to an unstable version?

Looking at repology it seems fedora currently uses the c2860cc version of the driver, it looks like the diff doesn't contain very unstable changes: https://github.com/elFarto/nvidia-vaapi-driver/compare/v0.0.13...c2860cc
