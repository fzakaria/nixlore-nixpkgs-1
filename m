From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: should `system.autoUpgrade` still exist?
Date: Mon, 23 Sep 2024 16:13:37 +0000
Message-ID: <343996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343996
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There have been a few issues that pop up in unofficial community spaces about how autoUpgrade would break their systems. The most recent of which was that because their configuration was not in the default location, their system lost some unique configuration changes.

Now while I havent confirmed exactly how true this is, I think in general an option like this serves to be more problematic on a system like NixOS more than anything. There are also other concerning cases, such as a system that has both auto upgrade and auto gc enabled, imagine having an update bump and then a gc soon after..

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343996
