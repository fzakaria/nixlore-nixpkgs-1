From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add KeePassXC program settings
Date: Sat, 21 Oct 2023 23:27:32 +0000
Message-ID: <262631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262631
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

KeePassXC is a program with security-critical implications, so it would be good to be able to configure it declaratively in NixOS. Some ideas:

- [ ] Extract configuration options for important/all parts of `keepassxc.ini`
- [ ] Set up browser integration when enabling it. For example, if Firefox browser integration is enabled, set `config.programs.firefox.policies.ExtensionSettings."keepassxc-browser@keepassxc.org" = {install_url = "https://addons.mozilla.org/firefox/downloads/latest/keepassxc-browser/latest.xpi"; installation_mode = "force_installed";};`. Wait for #262623 before working out the details.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262631
