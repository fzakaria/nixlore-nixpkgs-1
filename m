From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxflat: init at 1.27.1
Date: Tue, 18 Feb 2025 20:03:57 +0000
Message-ID: <375229.r2624909939@nixpkgs.nixlore.dev>
In-Reply-To: <375229@nixpkgs.nixlore.dev>
References: <375229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375229#pullrequestreview-2624909939
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should the [udev rule](https://github.com/Lawstorant/boxflat?tab=readme-ov-file#udev-rule-installation-for-flatpak) be included? I get this message at launch stating I should add the rule. (I have no Moza equipment nor any prior setup on my machine that would support it). [Something like this would probably work](https://github.com/NixOS/nixpkgs/blob/d74a2335ac9c133d6bbec9fc98d91a77f1604c1f/pkgs/by-name/rp/rpcs3/package.nix#L134).

![image](https://github.com/user-attachments/assets/79d00051-2779-4e1c-b129-a10f09aa91f6)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 375229`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- boxflat
- boxflat.dist
