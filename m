From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Sat, 21 Dec 2024 21:42:13 +0000
Message-ID: <359365.r2519158620@nixpkgs.nixlore.dev>
In-Reply-To: <359365@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#pullrequestreview-2519158620
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I believe I've tested this PR enough, I think it's alright to merge as it is currently : 
- Tested x64_86 (Systemd-boot)
- Tested ARM (Systemd-boot)

They boot all fine on my side, I haven't seen any issues on them and the serial console allows to select NixOS generations.

Thanks again for the work done @codgician

Reviewed-by: AkechiShiro <AkechiShiro@users.noreply.github.com>
