From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-settings-daemon: add withSystemd option
Date: Fri, 11 Oct 2024 23:33:36 +0000
Message-ID: <347859.r2363671206@nixpkgs.nixlore.dev>
In-Reply-To: <347859@nixpkgs.nixlore.dev>
References: <347859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347859#pullrequestreview-2363671206
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks okay, systemd only appears to be used for [managing g-r-d](https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/blob/3ecf3dd3e5018bff39daf305c0c6381eda7aefe6/plugins/sharing/gsd-sharing-manager.c#L135-145). Thanks.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
