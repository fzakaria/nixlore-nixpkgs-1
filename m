From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.extra-cmake-modules: fix for strictDeps
Date: Sun, 26 Jan 2025 09:47:24 +0000
Message-ID: <376831.c2614301530@nixpkgs.nixlore.dev>
In-Reply-To: <376831@nixpkgs.nixlore.dev>
References: <376831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376831#issuecomment-2614301530
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is fine, I'm not sure if propagating cmake/pkg-config as `buildInputs` is correct though.
