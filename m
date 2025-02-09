From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcosmicAppHook: init
Date: Sun, 09 Feb 2025 05:17:58 +0000
Message-ID: <380312.c2646074650@nixpkgs.nixlore.dev>
In-Reply-To: <380312@nixpkgs.nixlore.dev>
References: <380312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380312#issuecomment-2646074650
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 This is mostly a wrapper _for_ software that uses the `libcosmic` library where we are adding a "wrapper" (not really) for X11 and Wayland libraries without duplicating it in the `package.nix`/`default.nix` and maybe risk missing some core library.

@HeitorAugustoLN I have the code that uses this apphook ready. Just waiting for this PR to merge. :)
