From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mikutter: fix build against current glib
Date: Wed, 06 Dec 2023 21:49:09 +0000
Message-ID: <271685.c1843744543@nixpkgs.nixlore.dev>
In-Reply-To: <271685@nixpkgs.nixlore.dev>
References: <271685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271685#issuecomment-1843744543
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @a-n-n-a-l-e-e 

Sorry for the late reply. Looks good! :)

I was able to build and start the application with your branch, so I guess it's better to switch to a PR based on your changes instead. I'll close mine.

I don´t really know what the plugin directory does... I guessed that it was there for the `"plugin"` group specified in the Gem declaration, but if I delete it, `nix-build` doesn't trigger any changes to the build (and just reuses the cached result). ¯\_(ツ)_/¯
