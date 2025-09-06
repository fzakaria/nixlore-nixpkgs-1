From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: init at 0.5.10
Date: Sat, 06 Sep 2025 20:23:43 +0000
Message-ID: <415884.c3263184680@nixpkgs.nixlore.dev>
In-Reply-To: <415884@nixpkgs.nixlore.dev>
References: <415884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415884#issuecomment-3263184680
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could look like a need to patch libglycin itself so we should move the libglycin patches into the libglycin derivation itself so it can be reused by other apps similar to `glycin-loaders.patches` using `glycin-loaders.passthru.glycinPathsPatch`

Most adwaita applications that use glycin are Rust based ones and bazaar is the only consumer of libglycin in nixpkgs at this point so it seems we're discovering incompatibilities now. 

If we can find another adwaita application that used libglycin that would be helpful to cross-check.
