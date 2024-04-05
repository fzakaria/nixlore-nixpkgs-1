From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox does not use dbus notifications under wayland
Date: Fri, 05 Apr 2024 06:22:11 +0000
Message-ID: <301362.c2039034061@nixpkgs.nixlore.dev>
In-Reply-To: <301362@nixpkgs.nixlore.dev>
References: <301362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301362#issuecomment-2039034061
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doing `systemctl is-active graphical.target` returns "inactive"

maybe those exec_always commands would change that, but this should really just work out of the box.
