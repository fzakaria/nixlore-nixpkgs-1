From: "rehmano" <rehmano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bolt-launcher: RS3 crashes on loading window
Date: Thu, 26 Jun 2025 17:41:39 +0000
Message-ID: <420049.c3009274235@nixpkgs.nixlore.dev>
In-Reply-To: <420049@nixpkgs.nixlore.dev>
References: <420049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420049#issuecomment-3009274235
X-GitHub-Login: rehmano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After further debugging it seems to launch fine on X11 with `bolt-launcher:0.15.0` however crashes on Wayland, not sure what caused that to break.
