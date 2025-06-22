From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_gaphor:_3.0.0_=E2=86=92_3.1.0;_overhaul_derivat?= =?utf-8?q?ion_builder?=
Date: Sun, 22 Jun 2025 03:55:27 +0000
Message-ID: <418335.c2993917884@nixpkgs.nixlore.dev>
In-Reply-To: <418335@nixpkgs.nixlore.dev>
References: <418335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418335#issuecomment-2993917884
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Rebased on current master
- Replaced `gaphor install-schemas` with manual installation:

```bash
install -Dm644 gaphor/ui/installschemas/org.gaphor.Gaphor.gschema.xml -t $out/share/glib-2.0/schemas/
glib-compile-schemas $out/share/glib-2.0/schemas/
```
- Changed styling of the install commands to be flat and rearranged order implicitly. 

I don't know if the lines should be split or not since it is very wide, so open to guidance on that.
