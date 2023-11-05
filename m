From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: package pritunl client as a service
Date: Sun, 05 Nov 2023 20:36:38 +0000
Message-ID: <265724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265724
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently to use pritunl client I have to start the `pritunl-client-service` with root privileges and then use the `pritunl-client-electron` to connect to my relevant OpenVPN profile.
It would make it much easier to use package this as a singular systemd service

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265724
