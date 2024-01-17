From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgsMusl.ponyc: mark broken for musl
Date: Wed, 17 Jan 2024 22:14:00 +0000
Message-ID: <281641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281641
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsMusl.ponyc: mark broken for musl

Tracking issue: https://github.com/NixOS/nixpkgs/issues/281592

> Error: pop_var_context: head of shell_variables not a function context

CC @kamilchm @patternspandemic @redvers


(Pony is now broken in master.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/281641
base-commit: 221d90520ae684fddad2f93409fef6d005d8c25f
