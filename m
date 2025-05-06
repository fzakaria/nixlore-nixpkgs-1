From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert bad langchain update
Date: Tue, 06 May 2025 22:25:03 +0000
Message-ID: <404770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404770
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partially reverts #403132:
1. Undoes the bad langchain update, reverting to 0.3.24
2. Leaves langchain-deepseek intact

Supersedes #404757

Original triggered a Hydra build error:  https://hydra.nixos.org/build/296531859

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404770
base-commit: f711bf8d311bee1bc28f16a80b29ae179d579950
