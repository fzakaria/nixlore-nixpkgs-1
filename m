From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove GTK2 from a typical plasma installation
Date: Fri, 22 Dec 2023 02:01:45 +0000
Message-ID: <270266.c1867137850@nixpkgs.nixlore.dev>
In-Reply-To: <270266@nixpkgs.nixlore.dev>
References: <270266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270266#issuecomment-1867137850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can enable it again, by setting the programs.gnupg.agent.pinentryFlavor option.

GTK2 is deprecated since almost exactly 3 years now https://blog.gtk.org/2020/12/16/gtk-4-0/
