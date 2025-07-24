From: "leonhma" <leonhma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth not working on latest nixos-unstable commit
Date: Thu, 24 Jul 2025 10:08:40 +0000
Message-ID: <346443.c3112869703@nixpkgs.nixlore.dev>
In-Reply-To: <346443@nixpkgs.nixlore.dev>
References: <346443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346443#issuecomment-3112869703
X-GitHub-Login: leonhma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still happening, now also on 25.05 stable. My bluetooth mouse (Razer Aetheris) fails to connect and enters a connecting - disconnected - connecting - ... loop. It was already paired.
The error message is `Bluetooth: hci0: ACL packet for unknown connection handle 3837`. The error appeared with both 6.6 and 6.15 kernels.
