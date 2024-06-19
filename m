From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: move TOPOLOGY_FILE_PATH and DATABASE_PATH into nvidia-fabricmanager service definition
Date: Wed, 19 Jun 2024 20:59:48 +0000
Message-ID: <320830.r2129036346@nixpkgs.nixlore.dev>
In-Reply-To: <320830@nixpkgs.nixlore.dev>
References: <320830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320830#pullrequestreview-2129036346
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Makes sense to me, reducing the scope to one where `nvidia_x11` is known to be non-null

Reviewed-by: FireyFly <FireyFly@users.noreply.github.com>
