From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdepackages.kate: missing icons on non-kde / gnome
Date: Wed, 19 Feb 2025 07:54:16 +0000
Message-ID: <383116.c2667827453@nixpkgs.nixlore.dev>
In-Reply-To: <383116@nixpkgs.nixlore.dev>
References: <383116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383116#issuecomment-2667827453
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

breeze-icons is who sets the icon theme. kiconthemes just uses its API. But some apps use breeze-icons' API directly.

https://invent.kde.org/frameworks/breeze-icons/-/blob/master/src/lib/breezeicons.cpp?ref_type=heads#L16
