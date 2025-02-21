From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] gnupg: don't use autoreconfHook
Date: Fri, 21 Feb 2025 10:38:50 +0000
Message-ID: <383887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383887
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're just staging this fallout fix after the last staging-next (PR https://github.com/NixOS/nixpkgs/pull/380680 ).  It's unfortunately a relatively large rebuild on *-linux (twice roughly 25k, I think).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/383887
base-commit: d11d29e82ff1721112f764daa7045247ab89f78a
