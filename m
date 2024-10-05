From: "RaySlash" <RaySlash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yofi: fix build
Date: Sat, 05 Oct 2024 03:04:55 +0000
Message-ID: <344811.c2394877551@nixpkgs.nixlore.dev>
In-Reply-To: <344811@nixpkgs.nixlore.dev>
References: <344811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344811#issuecomment-2394877551
X-GitHub-Login: RaySlash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @ocfox , I believe it would be easier to follow the upstream repo changes rather than making a patch yourselves. You can update the rev of yofi itself as the `time` crate issue has been fixed upstream. As there is no official release, you could name it `unstable-05102024` for example.
