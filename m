From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 packages do not handle webp or avif image formats
Date: Mon, 22 Apr 2024 07:54:47 +0000
Message-ID: <304523.c2068729857@nixpkgs.nixlore.dev>
In-Reply-To: <304523@nixpkgs.nixlore.dev>
References: <304523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304523#issuecomment-2068729857
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If that Krita plugin can't work without it, then we need to think about how to propagate that dependency to Krita _if_ the plugin is used. For Dolphin and such, we can't really expect to add every single image format to every single program that may want to display it.
