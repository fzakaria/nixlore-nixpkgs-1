From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce.xfce4-settings: add integration with colord and fix Upower
Date: Sun, 24 Nov 2024 15:46:09 +0000
Message-ID: <323010.c2496078444@nixpkgs.nixlore.dev>
In-Reply-To: <323010@nixpkgs.nixlore.dev>
References: <323010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323010#issuecomment-2496078444
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I think I will disable upower again, it looks like this is disabled because it actually causes issue like https://gitlab.xfce.org/xfce/xfce4-settings/-/issues/222.

https://github.com/NixOS/nixpkgs/pull/358747
