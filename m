From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-manual: init
Date: Tue, 16 Jul 2024 04:04:30 +0000
Message-ID: <311459.c2229970474@nixpkgs.nixlore.dev>
In-Reply-To: <311459@nixpkgs.nixlore.dev>
References: <311459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311459#issuecomment-2229970474
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is one thing I could do that would satisfy `nixpkgs-check-by-name` and the existing code: move everything, web assets and all, into `pkgs/by-name/ni/nixpkgs-manual` and make a symlink to that directory replacing the `doc/` directory.
