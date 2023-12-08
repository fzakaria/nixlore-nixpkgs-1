From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tensorflow: 2.13.0 -> 2.15.0
Date: Fri, 08 Dec 2023 08:23:57 +0000
Message-ID: <270014.c1846752063@nixpkgs.nixlore.dev>
In-Reply-To: <270014@nixpkgs.nixlore.dev>
References: <270014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270014#issuecomment-1846752063
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the notification. 2.15.0 will likely require some more in-depth changes after the recommended compiler has been changed to clang as of 2.14.0. I uploaded my 2.14.0 build here: https://github.com/NixOS/nixpkgs/pull/272838, which might help to some extent. I do also plan to upload my WIP 2.15.0 changes.
