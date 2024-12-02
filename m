From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.filesystem.packagesFromDirectoryRecursive: refactor
Date: Mon, 02 Dec 2024 07:21:50 +0000
Message-ID: <359941.c2510756695@nixpkgs.nixlore.dev>
In-Reply-To: <359941@nixpkgs.nixlore.dev>
References: <359941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359941#issuecomment-2510756695
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow, and I have no idea how, this breaks the installer tests. Reverting now. https://hydra.nixos.org/build/280638285
