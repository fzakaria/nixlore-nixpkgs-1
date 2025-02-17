From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imager: init at 4.4-01
Date: Mon, 17 Feb 2025 20:02:04 +0000
Message-ID: <367248.c2663984372@nixpkgs.nixlore.dev>
In-Reply-To: <367248@nixpkgs.nixlore.dev>
References: <367248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367248#issuecomment-2663984372
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so it seems that `lesstif` in `staging-next` fail to build on `x86_64-linux` and `aarch64-linux`:
https://hydra.nixos.org/build/289829017
https://hydra.nixos.org/build/289829015
I'm not sure why I could not reproduce it on `aarch64-linux` though. @lafrenierejm: Did you rebase on this PR on `staging-next` somehow?
