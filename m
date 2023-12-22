From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: fix build when doCheck = false
Date: Fri, 22 Dec 2023 15:18:38 +0000
Message-ID: <275867.c1867804663@nixpkgs.nixlore.dev>
In-Reply-To: <275867@nixpkgs.nixlore.dev>
References: <275867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275867#issuecomment-1867804663
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using `lib.optionals` on the two meson flags related to tests would be a start, yes.
