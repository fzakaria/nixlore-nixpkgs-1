From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Fri, 04 Oct 2024 06:47:57 +0000
Message-ID: <337345.c2392947095@nixpkgs.nixlore.dev>
In-Reply-To: <337345@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#issuecomment-2392947095
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are we willing to take on the maintenance burden that comes from offering this API?

I wouldn't even call it an API, it's more like syntactic sugar that avoid a lot of manual boilerplate for some common features.
And there's really not much to maintain: ALSA hasn't changed significantly in like 10 years.
