From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MELPA update fails
Date: Sat, 19 Oct 2024 14:27:56 +0000
Message-ID: <349791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349791
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On commit 76e497cb6adb6ee0f32ba02a24c88637baf14d37, when I run the `update-melpa` script, I get 

```
error: path '/dev/fd/63' is a symlink
error: path '/dev/fd/63' is a symlink
error: path '/dev/fd/63' is a symlink
error: path '/dev/fd/63' is a symlink
ERROR: exited abnormally with code 1

Deleted melpa checkout /tmp/melpa-YPWvqO
error: path '/dev/fd/63' is a symlink
error: path '/dev/fd/63' is a symlink
ERROR: (wrong-type-argument hash-table-p ERROR: exited abnormally with code 1
)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349791
