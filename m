From: "Plamper" <Plamper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IBus module should not set `GTK_IM_MODULE = "ibus"` under gnome
Date: Thu, 06 Mar 2025 20:40:03 +0000
Message-ID: <300597.c2704892289@nixpkgs.nixlore.dev>
In-Reply-To: <300597@nixpkgs.nixlore.dev>
References: <300597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300597#issuecomment-2704892289
X-GitHub-Login: Plamper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found out this also breaks the positioning of the picker window when display scale is set to a different value than 100% in gnome settings.
