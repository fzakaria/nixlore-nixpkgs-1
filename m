From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rofi: missing man page
Date: Sat, 08 Mar 2025 16:47:55 +0000
Message-ID: <388233.c2708390025@nixpkgs.nixlore.dev>
In-Reply-To: <388233@nixpkgs.nixlore.dev>
References: <388233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388233#issuecomment-2708390025
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, rofi uses pandoc for manpage generation so it just needed to be added as a `nativeBuildInput` (since pandoc is called at build time) and now you can `man rofi` and co. to your heart's content. 

Thanks for pointing out where the docs could be.
