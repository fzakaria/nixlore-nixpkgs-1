From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "Invalid URL" when updating channels on current nixos-unstable
Date: Wed, 01 Nov 2023 17:38:29 +0000
Message-ID: <264852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264852
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a tracking issue for informational purposes.

Original issue: https://github.com/NixOS/nixpkgs/issues/264602

Fix: https://github.com/NixOS/nixpkgs/pull/264608 - [PR tracker](http://nixpk.gs/pr-tracker.html?pr=264608)
Followup: https://github.com/NixOS/nixpkgs/pull/264831 - [PR tracker](http://nixpk.gs/pr-tracker.html?pr=264831)

Recovery instructions (run as root after the fix PRs are included in your desired channel):

```
# rm /root/.nix-channels
# nix-channel --add https://channels.nixos.org/nixos-unstable nixos
# nix-channel --update
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264852
