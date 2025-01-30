From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_librsvg:_2.58.3_=E2=86=92_2.59.2?=
Date: Thu, 30 Jan 2025 10:56:04 +0000
Message-ID: <377446.c2624160584@nixpkgs.nixlore.dev>
In-Reply-To: <377446@nixpkgs.nixlore.dev>
References: <377446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377446#issuecomment-2624160584
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`efl` is also broken on `staging-next` via `mint-x-icons` → `humanity-icon-theme`:

```
ERROR: noBrokenSymlinks: the symlink /nix/store/a6zlsqb5hy33rjz9lb7k34f94rgs834n-humanity-icon-theme-0.6.16/share/icons/Humanity/apps/24/gnome-searchtool.svg points to a missing target /nix/store/a6zlsqb5hy33rjz9lb7k34f94rgs834n-humanity-icon-theme-0.6.16/share/icons/Humanity/actions/24/edit-find.svg
```

Edit(@bobby285271): Thanks, I am now aware of #370750.
