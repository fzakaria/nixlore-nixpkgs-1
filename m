From: "teekuningas" <teekuningas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aider-chat: fix aider-chat's flake8 lint invocation for python
Date: Wed, 28 May 2025 18:02:24 +0000
Message-ID: <411827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411827
X-GitHub-Login: teekuningas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous flake8-invocation-fix should not work anymore given linter.py currently uses "python -m flake8" pattern and "python -m path" is not valid? @happysalada

---
GitHub: https://github.com/NixOS/nixpkgs/pull/411827
base-commit: 6d2955e73f55956ab87e5e3025471da9c81f8364
