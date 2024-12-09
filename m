From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: fix build for macOS
Date: Mon, 09 Dec 2024 01:39:41 +0000
Message-ID: <363327.c2526605209@nixpkgs.nixlore.dev>
In-Reply-To: <363327@nixpkgs.nixlore.dev>
References: <363327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363327#issuecomment-2526605209
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


  Log
```
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_tl.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_fil.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_ceb.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_hi.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_hil.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_ur.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_fi.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_el.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_gl.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_no.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_da.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_ro.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_sl.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_sk.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_eu.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_sr.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_fa.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_ha.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_bg.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_is.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_pa.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_sq.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_he.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_yi.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_th.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_sn.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_km.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_si.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_zu.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_xh.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_ms.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_mi.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_ga.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_uz.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_vi.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_lv.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_ku.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_lt.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_bs.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_mk.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_ko.qm
-- Installing: /nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/share/qt6/translations/QOwnNotes_et.qm
mv: cannot stat '/nix/store/1fq8jcv4ziaf16d5c5a7748jlvgpr2j7-qownnotes-24.11.2/bin/QOwnNotes.app': No such file or directory
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 363327`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- qownnotes
