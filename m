From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperwork: 2.2.2 -> 2.2.3
Date: Sun, 09 Jun 2024 19:20:04 +0000
Message-ID: <318545.c2156747658@nixpkgs.nixlore.dev>
In-Reply-To: <318545@nixpkgs.nixlore.dev>
References: <318545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318545#issuecomment-2156747658
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hum the failure is weird as nixpkgs-review works locally on x86_64-linux:
```
14 packages built:
paperwork paperwork.dist python311Packages.openpaperwork-core python311Packages.openpaperwork-core.dist python311Packages.openpaperwork-gtk python311Packages.openpaperwork-gtk.dist python311Packages.paperwork-backend python311Packages.paperwork-backend.dist python311Packages.paperwork-shell python311Packages.paperwork-shell.dist python312Packages.openpaperwork-core python312Packages.openpaperwork-core.dist python312Packages.openpaperwork-gtk python312Packages.openpaperwork-gtk.dist
```
Ofborg also seems happy.
