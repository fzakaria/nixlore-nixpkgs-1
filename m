From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitwarden-desktop: work with firefox.nativeMessagingHosts
Date: Tue, 08 Oct 2024 21:23:05 +0000
Message-ID: <347350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347350
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bitwarden-desktop has a native messaging hosst so the firefox extension can communicate with desktop app for biometric authentication.

#339384 fixes the dynamically installed native messaging host file; however, I was wondering if we should actually not be installing that file in the user's home at all, and instead rely on the nativeMessagingHosts argument to the firefox wrapper.

Wanted to ask the firefox maintainers @lovesegfault @mweinelt @jopejoe1 if there's a preferred way to do this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347350
