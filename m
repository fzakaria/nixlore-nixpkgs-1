From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indicator-sound-switcher: fix Gtk Namespace error
Date: Sun, 07 Jul 2024 07:21:25 +0000
Message-ID: <325177.c2212352236@nixpkgs.nixlore.dev>
In-Reply-To: <325177@nixpkgs.nixlore.dev>
References: <325177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325177#issuecomment-2212352236
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, do you mind also changing that `platforms = [ "x86_64-linux" ];` to `platforms = platforms.linux` in another PR?
