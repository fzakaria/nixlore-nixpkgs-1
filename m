From: "tehmatt" <tehmatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nvidia-x11:_add_an_assert_that_`useSettings`_im?= =?utf-8?q?plies_more_than_`libsO=E2=80=A6?=
Date: Thu, 11 Jan 2024 05:18:17 +0000
Message-ID: <278915.c1886259966@nixpkgs.nixlore.dev>
In-Reply-To: <278915@nixpkgs.nixlore.dev>
References: <278915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278915#issuecomment-1886259966
X-GitHub-Login: tehmatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting this assert when using `home-manager` + `nixGL`, both of which worked on previous nixpkgs versions.  Presumably this is because `nixGL` should be setting `useSettings = false`.
