From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.invidious: unstable-2022-11-28 -> 0.2.6
Date: Mon, 23 Oct 2023 22:50:53 +0000
Message-ID: <262561.r1693627037@nixpkgs.nixlore.dev>
In-Reply-To: <262561@nixpkgs.nixlore.dev>
References: <262561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262561#pullrequestreview-1693627037
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which is also listed on kodi.tv

I'm that case we should just use `fetchzip` like we do [here](https://github.com/NixOS/nixpkgs/blob/5550a85a087c04ddcace7f892b0bdc9d8bb080c8/pkgs/applications/video/kodi/addons/arrow/default.nix#L7), shouldn't we?

then we stay with the version the `kodi` promotes/provides
