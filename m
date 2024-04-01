From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking] Remove all uses of `lib.mdDoc`
Date: Mon, 01 Apr 2024 16:42:58 +0000
Message-ID: <300735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300735
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/237557 was merged, `lib.mdDoc` has been a no-op. Let's remove the places that use it.

```
$ rg -w '(lib\.)?mdDoc' -o --no-filename | sort | uniq -c
  12356 lib.mdDoc
   1242 mdDoc
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300735
