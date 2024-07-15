From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ldconfig` doesn't work
Date: Mon, 15 Jul 2024 19:10:16 +0000
Message-ID: <285642.c2229200358@nixpkgs.nixlore.dev>
In-Reply-To: <285642@nixpkgs.nixlore.dev>
References: <285642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285642#issuecomment-2229200358
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@carschandler I think to remember that the conclusion was to also use `LD_PRELOAD` variables for python to work, a library has even been created for this, but I think it just does a bunch of export, but I can't remember the name.
