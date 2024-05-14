From: "AronNovak" <AronNovak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Always use "nodev" for Grub to not fail on NVMe-powered AWS EC2 instances
Date: Tue, 14 May 2024 11:24:20 +0000
Message-ID: <311633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311633
X-GitHub-Login: AronNovak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[#62824](https://github.com/NixOS/nixpkgs/issues/62824)

It should be carefully considered if the `efi` condition was really needed, so far seemingly it's not optimal.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/311633
base-commit: 609d8d60c183f03dd7f7cd47c7c9409b84b1ab2e
