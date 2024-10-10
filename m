From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-desktop: add withSystemd option
Date: Thu, 10 Oct 2024 17:39:01 +0000
Message-ID: <347755.r2361022400@nixpkgs.nixlore.dev>
In-Reply-To: <347755@nixpkgs.nixlore.dev>
References: <347755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347755#pullrequestreview-2361022400
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks okay, it appears to be mostly for [systemd scope management](https://gitlab.gnome.org/GNOME/gnome-desktop/-/blob/3bd4bdde4c37490058626ecdc80c593b48f20235/libgnome-desktop/gnome-systemd.c) which will not work on non-systemd servers anyway. Thanks.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
