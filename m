From: "jjramsey" <jjramsey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-astronaut: module QtMultimedia is not installed
Date: Sat, 19 Jul 2025 23:52:59 +0000
Message-ID: <390251.c3092636731@nixpkgs.nixlore.dev>
In-Reply-To: <390251@nixpkgs.nixlore.dev>
References: <390251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390251#issuecomment-3092636731
X-GitHub-Login: jjramsey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have the same problem, but adding `kdePackages.qtmultimedia` didn't change anything. Here is my sddm config:

Looks like you added `kdePackages.qtmultimedia` to `services.displayManager.sddm.extraPackages` instead of  `environment.systemPackages`. Adding it to `environment.systemPackages` works for me.
