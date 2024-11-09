From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GNOME updates 2024-11-05
Date: Sat, 09 Nov 2024 23:30:27 +0000
Message-ID: <353824.r2425604822@nixpkgs.nixlore.dev>
In-Reply-To: <353824@nixpkgs.nixlore.dev>
References: <353824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353824#pullrequestreview-2425604822
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Went through the upstream commit logs, the changes look okay:

- Looking at <https://gitlab.gnome.org/GNOME/mutter/-/commit/11fca7df256258192aad6ea659ed6aa4fd634f3b>, we might want to cherry-pick [X11 patch](https://gitlab.freedesktop.org/xorg/lib/libx11/-/merge_requests/264) like Fedora does

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
