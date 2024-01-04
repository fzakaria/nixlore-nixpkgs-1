From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GDM/Gnome: make login screen icon configurable
Date: Thu, 04 Jan 2024 08:56:56 +0000
Message-ID: <278516.c1876729837@nixpkgs.nixlore.dev>
In-Reply-To: <278516@nixpkgs.nixlore.dev>
References: <278516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278516#issuecomment-1876729837
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gdm package just overrides the default value. The issue is that dconf module expects `/` instead of `.` as settings directory separators.
