From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/eval: avoid potential script injection attack
Date: Thu, 21 Nov 2024 08:00:33 +0000
Message-ID: <357800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357800
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as in https://github.com/NixOS/nixpkgs/pull/357753 but without touching chunk size, which is unrelated to the original error.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/357800
base-commit: 143ce3aca90924aee3071e1d375aba89e563a9f7
