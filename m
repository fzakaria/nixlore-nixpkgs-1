From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] google-chrome: 125.0.6422.76 -> 125.0.6422.112
Date: Sat, 25 May 2024 05:45:28 +0000
Message-ID: <314505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314505
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
High CVE-2024-5274: Type Confusion in V8. Reported by Clément Lecigne of Google's Threat Analysis Group and Brendon Tiszka of Chrome Security on 2024-05-20

See https://chromereleases.googleblog.com/2024/05/stable-channel-update-for-desktop_23.html

@jnsgruk I saw that you committed the last version bump. Could you take a look? Thank you!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/314505
base-commit: cf6daa4ff804604849d9a7403743734aba23f070
