From: "dsyer" <dsyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jbang: make jbang able to see itself
Date: Tue, 18 Jun 2024 05:53:25 +0000
Message-ID: <320698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320698
X-GitHub-Login: dsyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand why it has been restricted to a limited PATH, but it seems
reasonable that jbang can execute itself. There are tools out there that
assume as much (e.g. the Jupyter kernel jbang-catalog).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/320698
base-commit: 1432cb1d743b331f6202ac051cd9f162502cb38c
