From: "edmundmiller" <edmundmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: goldwarden
Date: Tue, 02 Jan 2024 02:37:35 +0000
Message-ID: <278180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278180
X-GitHub-Login: edmundmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Goldwarden is a Bitwarden compatible desktop client. It focuses on providing useful desktop features that the official tools do not (yet) have or are not willing to add, and enhanced security measures that other tools do not provide, such as:

    Support for SSH Agent (Git signing and SSH login)
    System wide autotype (Gnome, KDE only for now)
    Biometric authentication (via Polkit) for each credential access
    Implements Bitwarden browser-extension biometrics on Linux
    Support for injecting environment variables into the environment of a cli command
    Vault content is held encrypted in memory and only briefly decrypted when needed
    Kernel level memory protection for keys (via the memguard library)
    Additional measures to protect against memory dumps
    Passwordless login (Both logging in, and approving logins)
    Fido2 (Webauthn) support
    more to come...?

The aim is not to replace the official clients, but to complement by implementing the missing features.

**Metadata**

* homepage URL: https://github.com/quexten/goldwarden
* source URL: https://github.com/quexten/goldwarden
* license: mit
* platforms: linux, darwin

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278180
