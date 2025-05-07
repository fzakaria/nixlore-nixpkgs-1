From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: mark broken on darwin
Date: Wed, 07 May 2025 15:20:52 +0000
Message-ID: <404952.c2859024905@nixpkgs.nixlore.dev>
In-Reply-To: <404952@nixpkgs.nixlore.dev>
References: <404952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404952#issuecomment-2859024905
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noted during nixpkgs-review of #380263. Already broken on master, but darwin still tries to rebuild unsuccessfully on bump of binaryen and emscripten.
