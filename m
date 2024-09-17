From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: seabios: build non-CSM version for use by incus, lxd, etc?
Date: Tue, 17 Sep 2024 21:31:08 +0000
Message-ID: <342650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342650
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#291963 removed CSM support from OVMF because upstream had removed/deprecated it. However we currently only seem to build a CSM-compatible version of seabios, which is of no use now OVMF will not use it. Could we build a normal non-CSM version instead for use by incus, lxd, and any other packages that don't grab a prebuilt version from somewhere?

This seems to be the config that incus upstream uses for their debian / ubuntu packages:
https://github.com/zabbly/incus/blob/032a0da6f606c53e393cd98b952582bde1507462/.github/workflows/builds.yml#L455-L468
(though note apparent typo of `>` instead of `>>` on one line)

@AndersonTorres @adamcstephens @RaitoBezarius

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342650
