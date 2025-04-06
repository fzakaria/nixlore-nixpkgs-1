From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_u-config_0.33.1_=E2=86=92_0.33.3?=
Date: Sun, 06 Apr 2025 20:15:10 +0000
Message-ID: <396636.c2781631089@nixpkgs.nixlore.dev>
In-Reply-To: <396636@nixpkgs.nixlore.dev>
References: <396636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396636#issuecomment-2781631089
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcin-serwin’s PR sets `PKG_CONFIG_LIBDIR` to `/var/empty` whereas I opted to set it to an empty string.

I wonder which is the more sensible approach. So far I haven’t run into any build failures with using an empty string.
