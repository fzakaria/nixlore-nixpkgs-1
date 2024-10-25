From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-wallpaperengine: init at 0-unstable-2024-10-13
Date: Fri, 25 Oct 2024 08:24:38 +0000
Message-ID: <348336.c2437192770@nixpkgs.nixlore.dev>
In-Reply-To: <348336@nixpkgs.nixlore.dev>
References: <348336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348336#issuecomment-2437192770
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After properly starting the wallpaper engine and subscribing to the desired asset, `linux-wallpaperengine <workshop_id>` works as expected. This was a problem with the way I was using it.
Other than that, the code looks good and the vulnerability was removed. LGTM.
