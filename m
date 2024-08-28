From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scopehal-apps: init at 0-unstable-2024-08-22
Date: Wed, 28 Aug 2024 16:38:56 +0000
Message-ID: <336646.c2315814888@nixpkgs.nixlore.dev>
In-Reply-To: <336646@nixpkgs.nixlore.dev>
References: <336646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336646#issuecomment-2315814888
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As the original ffts repository is unmaintained I have opted to use https://github.com/ValveSoftware/ffts.

Valve seems to follow https://github.com/linkotec/ffts with just an extra branch for steamaudio. IMHO we should package from `linkotec/ffts` repository.

Also, as ffts has no recent stable releases, you should use "unstable-2019-03-19" as version.
