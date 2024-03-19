From: "Easedge" <Easedge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-browser-integration does not work in chrome or firefox
Date: Tue, 19 Mar 2024 18:00:36 +0000
Message-ID: <297230.c2007814863@nixpkgs.nixlore.dev>
In-Reply-To: <297230@nixpkgs.nixlore.dev>
References: <297230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297230#issuecomment-2007814863
X-GitHub-Login: Easedge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Make sure you use `programs.chromium.enable` or `programs.firefox.enable`, not just adding the package to `environment.systemPackages.`

Damn, that seems to be the problem. Can chrome use chromium's settings options?
