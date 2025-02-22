From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/iso-image: Consolidate ISOs Using Specialisations.
Date: Sat, 22 Feb 2025 03:18:34 +0000
Message-ID: <355893.c2675978258@nixpkgs.nixlore.dev>
In-Reply-To: <355893@nixpkgs.nixlore.dev>
References: <355893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355893#issuecomment-2675978258
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# New ISO sizes:

| Before | |
|-|-|
| Minimal | `1222800 (1.2G)` |
| GNOME | `2719744 (2.6G)` |
| Plasma | `3371808 (3.3G)` |

| After | |
|-|-|
| Minimal Combined | `1425408 (1.4G)` |
| Graphical Combined | `3842720 (3.7G)` |

---

# Screenshots of the new menus:

* Minimal
![Screenshot From 2025-02-21 19-23-48](https://github.com/user-attachments/assets/69ab7d22-c8df-48b8-9222-a88c77ca9ac8)
* Graphical
![Screenshot From 2025-02-21 19-24-43](https://github.com/user-attachments/assets/18dfc725-98cd-4347-886a-0e04a0badddb)
