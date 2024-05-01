From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] notmuch: install the vim plugin
Date: Wed, 01 May 2024 19:33:12 +0000
Message-ID: <308348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308348
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems I messed up squashing https://github.com/NixOS/nixpkgs/pull/308318

> Changes look good, but I haven't tested them. In any case, could you squash the commits please into 1 notmuch: install the vim plugin?

That's fixed now @doronbehar.

I'm still thinking about how to pick up the Ruby bindings. It would make it easier if they were in the same output. It doesn't look like there were any strong reasons against this https://github.com/NixOS/nixpkgs/pull/155056.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/308348
base-commit: 32c351874a4f01e2e8ad12b160ab53ff2068c7ed
