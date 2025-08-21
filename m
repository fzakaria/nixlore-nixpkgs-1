From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glycin-loaders: replace `glycinPathsPatch` with setup hook
Date: Thu, 21 Aug 2025 00:18:45 +0000
Message-ID: <364572.c3208523623@nixpkgs.nixlore.dev>
In-Reply-To: <364572@nixpkgs.nixlore.dev>
References: <364572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364572#issuecomment-3208523623
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After talking with @pluiedev on Discord, I've fixed the merge conflicts, tidied up the hook itself, and made it act more like similar hooks (`gdk-pixbuf` for example). There's some nice docs now too

Built against Loupe and all seems well :+1:
