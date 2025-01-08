From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmox-backup-client: use tag
Date: Wed, 08 Jan 2025 15:56:07 +0000
Message-ID: <371858.r2537547410@nixpkgs.nixlore.dev>
In-Reply-To: <371858@nixpkgs.nixlore.dev>
References: <371858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371858#pullrequestreview-2537547410
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
❯ nix-prefetch-git git://git.proxmox.com/git/proxmox-backup.git --rev v3.3.2
Initialized empty Git repository in /tmp/git-checkout-tmp-oymvkr6M/proxmox-backup/.git/
remote: Enumerating objects: 945, done.
remote: Counting objects: 100% (945/945), done.
remote: Compressing objects: 100% (865/865), done.
remote: Total 945 (delta 84), reused 544 (delta 43), pack-reused 0
Receiving objects: 100% (945/945), 5.17 MiB | 1.04 MiB/s, done.
Resolving deltas: 100% (84/84), done.
From git://git.proxmox.com/git/proxmox-backup
 * tag               v3.3.2     -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...

git revision is ed8bc69a50301ad420366d8431a7891b4992408d
path is /nix/store/izrm9gyyi9jchji9kjaczmhikx0bhq2l-proxmox-backup
git human-readable version is -- none --
Commit date is 2024-12-09 10:37:38 +0100
hash is 1dn33xz1m5nii0whj4k77789lxa96yvzk7mk56ydfazfviz9966j
{
  "url": "git://git.proxmox.com/git/proxmox-backup.git",
  "rev": "ed8bc69a50301ad420366d8431a7891b4992408d",
  "date": "2024-12-09T10:37:38+01:00",
  "path": "/nix/store/izrm9gyyi9jchji9kjaczmhikx0bhq2l-proxmox-backup",
  "sha256": "1dn33xz1m5nii0whj4k77789lxa96yvzk7mk56ydfazfviz9966j",
  "hash": "sha256-0piUftzuK9e8KbOe+bc3SXWa0DlnEgk5iNGWGn4fw7Y=",
  "fetchLFS": false,
  "fetchSubmodules": false,
  "deepClone": false,
  "leaveDotGit": false
}
```

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
