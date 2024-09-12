From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins: update on 2024-09-11
Date: Thu, 12 Sep 2024 06:55:33 +0000
Message-ID: <341146.c2345417747@nixpkgs.nixlore.dev>
In-Reply-To: <341146@nixpkgs.nixlore.dev>
References: <341146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341146#issuecomment-2345417747
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `sqlite` fails are expected. It crashes as soon as you try to build more than one simultaneously.

You mean, build multiple versions in parallel? Shouldn't nix sandbox fix this? It doesn't fail on master

https://hydra.nixos.org/jobset/nixpkgs/trunk#tabs-jobs
![Screenshot_2024-09-12-08-52-56-610_com kiwibrowser browser-edit](https://github.com/user-attachments/assets/f6fcd850-8dcc-402d-a9a8-88aa6ad064ae)
 @GaetanLepage
