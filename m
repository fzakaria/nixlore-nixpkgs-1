From: "nullie" <nullie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] `adwaita-icon-theme-legacy` should be used instead of `adwaita-icon-theme`
Date: Sat, 28 Mar 2026 11:23:32 +0000
Message-ID: <338008.c4147888232@nixpkgs.nixlore.dev>
In-Reply-To: <338008@nixpkgs.nixlore.dev>
References: <338008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338008#issuecomment-4147888232
X-GitHub-Login: nullie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a problem with missing `emblem-default` icon in pavucontrol and blueman. I've tried this to fix:
```
  gtk.iconTheme.name = "AdwaitaLegacy";
  gtk.iconTheme.package = pkgs.adwaita-icon-theme-legacy;
```
I've got the emblem-default icon from this, but all icons changed to completely different style:

https://github.com/user-attachments/assets/a0c63ce9-5744-437c-bd28-6d1d856f15a5

The original one was:

https://github.com/user-attachments/assets/acd71fb7-4a26-4b27-a111-677034a09ce3
