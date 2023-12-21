From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: fix build when doCheck = false
Date: Thu, 21 Dec 2023 20:38:04 +0000
Message-ID: <275867.c1866901022@nixpkgs.nixlore.dev>
In-Reply-To: <275867@nixpkgs.nixlore.dev>
References: <275867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275867#issuecomment-1866901022
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar How do I disable building tests?

I know nothing about meson and the `meson` section in the `nixpkgs` manual doesn't mention anything about disabling the building of tests.

Would removing the `"-Dinstalled-tests=true"` flag when `doCheck = false` do that or is something else needed?
