From: "andrewbaxter" <andrewbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dbus-cplusplus aarch64
Date: Mon, 20 Nov 2023 02:34:44 +0000
Message-ID: <268533.c1818117890@nixpkgs.nixlore.dev>
In-Reply-To: <268533@nixpkgs.nixlore.dev>
References: <268533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268533#issuecomment-1818117890
X-GitHub-Login: andrewbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently it also sets `CXX_FOR_BUILD` to `CXX` maybe?  I found a patch that deletes both of those (`remove_CXX_FOR_BUILD_stuff`) https://gerrit.automotivelinux.org/gerrit/c/AGL/meta-agl-demo/+/10455
