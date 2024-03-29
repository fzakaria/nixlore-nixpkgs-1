From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Fri, 29 Mar 2024 18:52:54 +0000
Message-ID: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://www.openwall.com/lists/oss-security/2024/03/29/4.

The trojaned source package is not in 23.11 but has been in unstable since https://github.com/NixOS/nixpkgs/commit/5c7c19cc7ef416b2f4a154263c6d04a50bbac86c. I'm trying to verify whether NixOS users are impacted by the exploit. I think we may be okay because NixOS doesn't have the openssh patch for systemd notification, and therefore openssh has no hook into liblzma.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300055
