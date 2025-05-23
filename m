From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdt-client: init at 2.0.112
Date: Fri, 23 May 2025 16:12:00 +0000
Message-ID: <409140.rc2104941415@nixpkgs.nixlore.dev>
In-Reply-To: <409140.patch.ddd3554d074e@nixpkgs.nixlore.dev>
References: <409140@nixpkgs.nixlore.dev> <409140.patch.ddd3554d074e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409140#discussion_r2104941415
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdt-client/update.sh b/pkgs/by-name/rd/rdt-client/update.sh

This update script is not used, because you're using `nix-update-script`. The file can be removed.

Not sure what exactly to do about nuget-deps.json, whether that's updated automatically that way or not.
