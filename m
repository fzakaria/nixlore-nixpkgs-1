From: "mevatron" <mevatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Powerdevil Crashes with Segmentation Fault and Fails to Restart Due to Timeout on NixOS
Date: Wed, 18 Dec 2024 01:49:12 +0000
Message-ID: <365433.c2550106694@nixpkgs.nixlore.dev>
In-Reply-To: <365433@nixpkgs.nixlore.dev>
References: <365433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365433#issuecomment-2550106694
X-GitHub-Login: mevatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads-up if anyone else is running into this crash. For me, it turned out that a few leftover `[DimDisplay]` entries (probably from 24.05?) in my `~/.config/powermanagementprofilesrc` file were causing powerdevil to crash. Once I removed those sections, everything started booting normally!
