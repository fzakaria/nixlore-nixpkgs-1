From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Potential utility to install package icons
Date: Wed, 03 Jan 2024 00:47:17 +0000
Message-ID: <278256.c1874730594@nixpkgs.nixlore.dev>
In-Reply-To: <278256@nixpkgs.nixlore.dev>
References: <278256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278256#issuecomment-1874730594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there is a lot which can go wrong here especially with icon sizes and sometimes required testing on wayland DEs this should probably done.

I think we should first try to generalize the most common patterns and convert those and leave the tricky cases left to manual installing the files
