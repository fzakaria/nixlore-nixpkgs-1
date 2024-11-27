From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.3.1
Date: Wed, 27 Nov 2024 12:50:59 +0000
Message-ID: <354855.c2503800057@nixpkgs.nixlore.dev>
In-Reply-To: <354855@nixpkgs.nixlore.dev>
References: <354855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354855#issuecomment-2503800057
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 @Wulfsta @broke @bcdarwin I've been recommended to ping you all to see if we can get VTK updated. It seems like your packages are incompatible with VTK 9.3.1, which might just be because the packages need to be updated.

Otherwise, let me know if there's a deeper issue with updating VTK, and if we need to have a `vtk_9_2_6` package to support apps that haven't upgraded and won't upgrade for a while!
