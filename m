From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prowlarr: add configurable dataDir and user/group options
Date: Tue, 20 May 2025 11:31:38 +0000
Message-ID: <408902.c2894003188@nixpkgs.nixlore.dev>
In-Reply-To: <408902@nixpkgs.nixlore.dev>
References: <408902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408902#issuecomment-2894003188
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks existing setups, because /var/lib/prowlarr is not a directory - it's a symlink to /var/lib/private/prowlarr due to how systemd DynamicUser things work.
