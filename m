From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Fri, 03 Nov 2023 07:00:10 +0000
Message-ID: <265056.c1791964052@nixpkgs.nixlore.dev>
In-Reply-To: <265056@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#issuecomment-1791964052
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alright, I'll look into this tomorrow morning. Would this mean that it technically doesn't work on distros which aren't NixOS

The package itself can be run on other distros, the user then just needs to set their groups and udev rules manually.

Besides that I don't think it's possible to exclude other distros using `meta.platforms`. `meta.platforms` essentially only states for which [OS, CPU architecture] combinations the package should work.
