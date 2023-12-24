From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphite Theme does not apply in XFCE environment
Date: Sun, 24 Dec 2023 15:06:38 +0000
Message-ID: <276349.c1868537827@nixpkgs.nixlore.dev>
In-Reply-To: <276349@nixpkgs.nixlore.dev>
References: <276349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276349#issuecomment-1868537827
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have noticed in XFCE that the selected theme in Appearance is not correctly applied if `xsettingsd` is running. In this case the theme specified in the `xsettingsd` configuration is applied.

In my setup I use `xsettingsd` to configure simple desktops or window managers that does not have a specific tool for this purpose.

After disabling `xsettingsd`, theme selecting in XFCE works as expected, and the Graphite theme can be applied successfully.
