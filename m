From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add pipewire config
Date: Thu, 14 Dec 2023 22:09:04 +0000
Message-ID: <272534.c1856762296@nixpkgs.nixlore.dev>
In-Reply-To: <272534@nixpkgs.nixlore.dev>
References: <272534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272534#issuecomment-1856762296
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is definitely not the way to do this. The default config should not be symlinked

If we assume that pipewire merges the settings correct, then I think this is the way to go.

> and using it as default option values resurfaces all the issues that led to the previous version of this being removed.

This was first done but later removed from this PR.
