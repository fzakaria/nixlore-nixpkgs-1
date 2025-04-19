From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsure: init at 0.4.0-unstable-2025-04-15
Date: Sat, 19 Apr 2025 14:45:42 +0000
Message-ID: <399529.c2816735758@nixpkgs.nixlore.dev>
In-Reply-To: <399529@nixpkgs.nixlore.dev>
References: <399529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399529#issuecomment-2816735758
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> building '/nix/store/yfl5fl8ydq0k66c3787vxcxm3id70zxj-unsure-0.4.0-unstable-2025-04-15-package-config.json.drv'...
> error: hash mismatch in fixed-output derivation '/nix/store/js5cs387b9l6c3pa54ginqzl6h8qgv02-source.drv':
>          specified: sha256-tXzJNxKG/ROMC1KPSxVpQe28G9AFg8JOgyKuxwLULMA=
>             got:    sha256-rn10vy6l12ToiqO4vGVT4N7WNlj6PY/r+xVzjmYqILw=
> ```

Thank you! Fixed, forgot to update the hash when updating the commit :facepalm:.
