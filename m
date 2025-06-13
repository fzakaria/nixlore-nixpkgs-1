From: "nozwock" <nozwock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_packet:_0.4.0_=E2=86=92_0.5.1?=
Date: Fri, 13 Jun 2025 05:23:10 +0000
Message-ID: <416076.c2969074279@nixpkgs.nixlore.dev>
In-Reply-To: <416076@nixpkgs.nixlore.dev>
References: <416076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416076#issuecomment-2969074279
X-GitHub-Login: nozwock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now you might want to patch the None with a hard coded locale directory that's available in the installed nix package?

```diff
-    locale_dirs: List[Path | None] = [None]  # None for system default locale dir
+    locale_dirs: List[Path] = [Path("/path/to/localedir/containing/packet.po's")]
```
