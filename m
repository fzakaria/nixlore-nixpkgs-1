From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `programs.ydotool.group` property
Date: Mon, 03 Jun 2024 20:07:28 +0000
Message-ID: <317013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317013
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would allow users to configure `users.users.<name>.extraGroups` and the like by referring to this setting rather than indirect references like `config.users.groups.ydotool.name` or magic strings like `"ydotool"`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317013
