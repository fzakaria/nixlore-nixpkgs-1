From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.ddterm: unbreak
Date: Thu, 23 Nov 2023 14:11:08 +0000
Message-ID: <269211.c1824502520@nixpkgs.nixlore.dev>
In-Reply-To: <269211@nixpkgs.nixlore.dev>
References: <269211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269211#issuecomment-1824502520
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to upstream, simply removing the `wrapGApp "$out/share/gnome-shell/extensions/ddterm@amezin.github.com/ddterm/app/dependencies-notification.js"` should be sufficient, as it is dead code anyways on NixOS given that all dependencies are properly installed.
