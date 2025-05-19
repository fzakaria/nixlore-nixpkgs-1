From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some KDE applications are duplicated and use unmaintained/partially broken `libsForQt5`
Date: Mon, 19 May 2025 10:08:26 +0000
Message-ID: <408671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408671
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While doing ZHF fixes, I noticed that a bunch of packages were broken due to `libsForQt5.marble` breaking. (e.g. kgeotag)

I found out that, these days, we have the KDE apps packaged in the `kdePackages` where there is e.g. an updated `marble` that works.

We should probably drop the separately packaged apps that use deps from `libsForQt5` in favour of adding them to `kdePackages` or dropping them entirely if they're not desired anymore.

cc @K900

---
GitHub: https://github.com/NixOS/nixpkgs/issues/408671
