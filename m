From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Fri, 16 May 2025 14:26:45 +0000
Message-ID: <406725.c2886879490@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-2886879490
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the source to use a hard-coded path to the patched `openvpn` and removed it from `bin/`. I've also removed `wg` from `bin/` and instead added `wireguard-tools` to the `PATH` environment of `nordvpnd.service`.

Additionally, I've added a `norduserd` user `systemd` service, which appears to fix nordvpn notifications.

Thanks again folks for the review!

![2025-05-16-165342_hyprshot](https://github.com/user-attachments/assets/acac0c9f-b72a-4234-a7c5-79aaa56d0a69)
