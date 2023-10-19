From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: phpExtensions.php-systemd
Date: Thu, 19 Oct 2023 21:14:44 +0000
Message-ID: <262142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262142
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for logging to systemd journal on nextcloud (`services.nextcloud.logType = "systemd"`): 
`nextcloud-setup-start[30889]: OCP\HintException: [0]: PHP extension php-systemd is not available. (Please install and enable PHP extension systemd if you wish to log to the Systemd journal.)`

**Metadata**

* homepage URL: -
* source URL: https://github.com/systemd/php-systemd
* license: mit
* platforms: linux, ...?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262142
