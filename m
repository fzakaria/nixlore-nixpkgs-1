From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadbeefPlugins.waveform-seekbar: init at 0-unstable-2024-11-13
Date: Mon, 07 Jul 2025 07:09:36 +0000
Message-ID: <391936.c3043737551@nixpkgs.nixlore.dev>
In-Reply-To: <391936@nixpkgs.nixlore.dev>
References: <391936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391936#issuecomment-3043737551
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I uncheck?

I did so.

One more thing, I forgot to mention: Please prefix the 2nd commit with `deadbeefPlugins.waveform-seekbar: ...` instead of the current `deadbeef/waveform-seekbar`. It needs to be a working attrpath to build the plugin, because that's what ofborg picks up to build this in CI.
