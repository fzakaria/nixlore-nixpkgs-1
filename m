From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Sat, 21 Sep 2024 12:37:38 +0000
Message-ID: <341219.c2365171811@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2365171811
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same link errors when trying to start steam, but it doesn't crash. I assume thats because I disabled hardware accelerated webviews, because they never worked for me.

I tried this and it fails to build the nvidia driver. "ln: failed to create symbolic link '': No such file or directory"
full log: https://gist.githubusercontent.com/NyCodeGHG/568f560442c7505053812389ec8078e2/raw/2d1773e49e7673dfbd00de1b42643b4e25f8d401/nvidia.log
