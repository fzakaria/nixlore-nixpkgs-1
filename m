From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2025-03-23
Date: Fri, 28 Mar 2025 10:23:27 +0000
Message-ID: <393234.c2760845408@nixpkgs.nixlore.dev>
In-Reply-To: <393234@nixpkgs.nixlore.dev>
References: <393234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393234#issuecomment-2760845408
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ofborg has yet to build this, even after a full day 😅

I would recommend trying out [nixpkgs-review on GHA](https://github.com/JohnRTitor/nixpkgs-review-gha). On top of @Defelo's code, I [patch it](https://github.com/JohnRTitor/nixpkgs-review-gha/commit/ff93440cf64793a536918ada677aa75c4d2b4383) such that it can handle things like linux kernel without breaking a sweat. You can even ask it to build only `linuxPackages_xanmod_latest.kernel inuxPackages_xanmod.kernel`. Takes around 2hrs per kernel.
