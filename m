From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fnott: 1.5.0 -> 1.6.0
Date: Tue, 16 Jul 2024 04:00:33 +0000
Message-ID: <318401.c2229963303@nixpkgs.nixlore.dev>
In-Reply-To: <318401@nixpkgs.nixlore.dev>
References: <318401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318401#issuecomment-2229963303
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My meson-foo isn't super strong, is there a way to override this `install_dir` [here](https://codeberg.org/dnkl/fnott/src/branch/master/dbus/meson.build#L7)? If not we could add a patch, but the environment variable seems cleaner in that case.
