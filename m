From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimix-icon-theme: 2023-06-26 -> 2025.02.10
Date: Wed, 12 Feb 2025 23:48:14 +0000
Message-ID: <381581.r2613494767@nixpkgs.nixlore.dev>
In-Reply-To: <381581@nixpkgs.nixlore.dev>
References: <381581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381581#pullrequestreview-2613494767
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was going to approve showing the list of files, but there were too many:
```
╰─λ find results/vimix-icon-theme-x86_64-linux/ -type f | wc -l
13774
╭─pedrohlc at desktop in /home/pedrohlc/.cache/nixpkgs-review/pr-381581
╰─λ find results/vimix-icon-theme-x86_64-linux/ -type f | tail -5
results/vimix-icon-theme-x86_64-linux/share/icons/Vimix-beryl/scalable/places/default-folder-publicshare.svg
results/vimix-icon-theme-x86_64-linux/share/icons/Vimix-beryl/scalable/places/default-folder-locked.svg
results/vimix-icon-theme-x86_64-linux/share/icons/Vimix-beryl/scalable/places/default-folder-video.svg
results/vimix-icon-theme-x86_64-linux/share/icons/Vimix-beryl/scalable/places/default-folder-pictures.svg
results/vimix-icon-theme-x86_64-linux/share/icons/Vimix-ruby-dark/index.theme
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
