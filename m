From: "sidkshatriya" <sidkshatriya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rr debugger: remove redundant line in buildInputs from rr's derivation
Date: Thu, 16 Nov 2023 14:31:44 +0000
Message-ID: <267898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267898
X-GitHub-Login: sidkshatriya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some `buildInputs` are repeated in rr debugger's derivation. Remove them.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267898
base-commit: 7d6db6d98b63e7eeff23cda3191c6aeee731e57e
