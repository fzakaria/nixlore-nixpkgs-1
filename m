From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Django 3 End-of-life
Date: Mon, 23 Oct 2023 11:01:03 +0000
Message-ID: <262907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262907
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi everyone, Django package maintainer here :wave: 

With Django 3.2.x running out of support after 2024/04/01 we have to make a decision how to handle it in NixOS 23.11.

https://endoflife.date/django

My preference would be to remove it before branch-off, but I fully expect you have packages that still require it. For now, I want you to check with your upstreams if and how their Django 4 migration is going, so we can make an informed decision.

- [x] jedi https://github.com/NixOS/nixpkgs/pull/262910
- [x] privacyidea https://github.com/NixOS/nixpkgs/pull/264584
- [ ] archivebox (@siraben) https://github.com/NixOS/nixpkgs/pull/354836
- [ ] baserow (@onny)
- [x] mailman #264324
- [x] etebase (@felschr)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262907
