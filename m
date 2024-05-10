From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkd-dispatcher: fix pygobject3
Date: Fri, 10 May 2024 10:20:13 +0000
Message-ID: <310291.c2104351224@nixpkgs.nixlore.dev>
In-Reply-To: <310291@nixpkgs.nixlore.dev>
References: <310291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310291#issuecomment-2104351224
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe `wrapGAppsNoGuiHook` with `dontWrapGApps = true` and passing `${gappsWrapperArgs[@]}` to `wrapProgram`?

I have changed it to `wrapGAppsNoGuiHook`. And also removed the `wrapProgram` to avoid creating 2 wrappers.
