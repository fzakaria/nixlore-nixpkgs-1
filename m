From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add force-build-new-FODs.sh maintainer script
Date: Tue, 21 May 2024 08:59:35 +0000
Message-ID: <313248.c2122126005@nixpkgs.nixlore.dev>
In-Reply-To: <313248@nixpkgs.nixlore.dev>
References: <313248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313248#issuecomment-2122126005
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I will try to give it a try when I've some time. Would be great to integrate it in nixpkgs review if ofborg is not going to run it automatically. But just wanted to drop a line saying that this is a nice to have and "easy" (compared to fixing nix directly) to implement mitigation, but a true fix would be to do it directly at nix's level as discussed in https://github.com/NixOS/nix/issues/969#issuecomment-2083382876 

For instance, I guess that this script would be unable to detect this kind of attack targeting a different architecture than the one of the current user?
