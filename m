From: "TheStachelfisch" <TheStachelfisch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] moonraker (and friends): update, wire up klipper-estimator analysis support
Date: Thu, 13 Mar 2025 18:20:21 +0000
Message-ID: <382068.c2722322769@nixpkgs.nixlore.dev>
In-Reply-To: <382068@nixpkgs.nixlore.dev>
References: <382068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382068#issuecomment-2722322769
X-GitHub-Login: TheStachelfisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You might want to restart systemd-tmpfiles.

Didn't do anything.
My tmp files on the system are also set to be cleaned on every boot with `boot.tmp.cleanOnBoot = true;`.
