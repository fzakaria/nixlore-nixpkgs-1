From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-studio: browser dock option missing
Date: Wed, 26 Mar 2025 05:12:10 +0000
Message-ID: <393285.c2753265291@nixpkgs.nixlore.dev>
In-Reply-To: <393285@nixpkgs.nixlore.dev>
References: <393285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393285#issuecomment-2753265291
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is the same bug as upstream, docks will work fine if you run OBS in X11 instead of Wayland; It's an issue with the CEF component and how everything renders.

https://github.com/obsproject/obs-browser/issues/279
