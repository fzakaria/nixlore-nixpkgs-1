From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing libstdc++ when cross-compiling for `arm-none-eabi*`
Date: Mon, 22 Jan 2024 11:24:00 +0000
Message-ID: <282872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282872
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using the cross-building infrastructure, using the `arm-none-eabi` crossSystem config skips building libstdc++. Any tips for how the support should be added?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282872
