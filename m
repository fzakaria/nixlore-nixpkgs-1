From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web-unwrapped,desktop}: 1.11.100 -> 1.11.102
Date: Wed, 28 May 2025 19:23:09 +0000
Message-ID: <410555.c2917377665@nixpkgs.nixlore.dev>
In-Reply-To: <410555@nixpkgs.nixlore.dev>
References: <410555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410555#issuecomment-2917377665
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A _hacky_ workaround could be to check for something like `services.gnome.gnome-keyring.enable` ourselfes and add the flag `--password-store="gnome-libsecret"` depending on the option?
