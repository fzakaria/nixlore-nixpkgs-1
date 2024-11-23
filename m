From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 4.2.3 -> 4.3.0
Date: Sat, 23 Nov 2024 17:42:38 +0000
Message-ID: <358085.r2456447710@nixpkgs.nixlore.dev>
In-Reply-To: <358085@nixpkgs.nixlore.dev>
References: <358085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358085#pullrequestreview-2456447710
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good!

Tested basic build again. Also tested running with `--gpu-backend vulkan` and that works okay enough. I would say it definitely still seems “experimental”, but that’s fine they enabled it upstream anyway and it’s useful for addon dev.

Reviewed-by: amarshall <amarshall@users.noreply.github.com>
