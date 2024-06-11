From: "lutzberger" <lutzberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dependency missing in python312Packages.remi
Date: Tue, 11 Jun 2024 07:16:05 +0000
Message-ID: <319021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319021
X-GitHub-Login: lutzberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using python312Packages.remi, the error comes:

 File "/nix/store/14xscarxvgxya6bqmf79bwxg5221f5pw-python3.12-remi-2022.7.27/lib/python3.12/site-packages/remi/__init__.py", line 34, in <module>
    from pkg_resources import get_distribution, DistributionNotFound
ModuleNotFoundError: No module named 'pkg_resources'

the python package pkg_resources is not in nix available in nix. Dependency is missing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319021
