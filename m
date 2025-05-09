From: "tobiasdiez" <tobiasdiez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sagemath: new meson build backend
Date: Fri, 09 May 2025 14:08:52 +0000
Message-ID: <405593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405593
X-GitHub-Login: tobiasdiez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just to let you guys know that sagemath now comes with a new meson-based build backend which hopefully will make it easier to maintain downstream distribution efforts.

Documentation can be found at https://doc.sagemath.org/html/en/installation/meson.html. Build and tests should pass, except for a few known issues that are tracked at https://github.com/sagemath/sage/issues/39872.

Please let me know if you experience any issues with the new build and I'm more than happy to help.

@collares @marshall

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405593
