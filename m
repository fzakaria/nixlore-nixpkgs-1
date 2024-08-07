From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: Simplify plugin loading
Date: Wed, 07 Aug 2024 13:02:58 +0000
Message-ID: <332800.c2273423235@nixpkgs.nixlore.dev>
In-Reply-To: <332800@nixpkgs.nixlore.dev>
References: <332800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332800#issuecomment-2273423235
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative to this plugin loading approach could be to provide a configuration file with a system plugin directory path, through the `VAPOURSYNTH_CONF_PATH` environment variable.

This could be done through a NixOS module or through wrappers, but both options have disadvantages. The former obviously precludes non‐NixOS use and the latter requires wrapping all binaries linked against libvapoursynth.

I also considered if there might be a good reason for loading all the plugins individually, but as far as I can tell, it should not make a difference.
