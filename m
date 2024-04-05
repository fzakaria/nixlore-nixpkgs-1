From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker_25 cannot be started with ZFS.
Date: Fri, 05 Apr 2024 17:35:42 +0000
Message-ID: <301242.c2040313809@nixpkgs.nixlore.dev>
In-Reply-To: <301242@nixpkgs.nixlore.dev>
References: <301242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301242#issuecomment-2040313809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please try specifying zfs as the storage driver. Seems to be https://github.com/docker/for-linux/issues/579
