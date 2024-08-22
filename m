From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Thu, 22 Aug 2024 23:23:02 +0000
Message-ID: <328544.c2305907680@nixpkgs.nixlore.dev>
In-Reply-To: <328544@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#issuecomment-2305907680
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/335504 was a mistake :laughing:, I think https://github.com/NixOS/nixpkgs/pull/336644 is a much more sensible solution.

It's a minimal change, that should not break anything even for people using `npmInstallHook` manually, but allows us to share code between `npmInstallHook` and `yarnInstallHook`.
