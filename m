From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openocd: mark broken on darwin
Date: Wed, 07 May 2025 15:20:48 +0000
Message-ID: <404951.c2859024641@nixpkgs.nixlore.dev>
In-Reply-To: <404951@nixpkgs.nixlore.dev>
References: <404951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404951#issuecomment-2859024641
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noted during nixpkgs-review of #380263. Already broken on master, but darwin still tries to rebuild unsuccessfully on bump of binaryen and emscripten.
