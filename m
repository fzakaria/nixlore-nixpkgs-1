From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raylib-python-cffi: init at 5.0.0.2, physac: init at 2.5-unstable-2024-05-21, raygui: init at 4.0-unstable-2024-05-21
Date: Thu, 23 May 2024 13:08:16 +0000
Message-ID: <313278.r2073920446@nixpkgs.nixlore.dev>
In-Reply-To: <313278@nixpkgs.nixlore.dev>
References: <313278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313278#pullrequestreview-2073920446
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thanks.

> Was the patch submitted upstream?

I don't think upstream wants this patch. Upstream expects `glfw`, `raygui`, and so on to be under `raylib/include/`, but we don't.

Reviewed-by: natsukium <natsukium@users.noreply.github.com>
