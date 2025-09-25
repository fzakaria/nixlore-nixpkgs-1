From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: WebApp crashes whole app
Date: Thu, 25 Sep 2025 19:18:38 +0000
Message-ID: <424868.c3335607216@nixpkgs.nixlore.dev>
In-Reply-To: <424868@nixpkgs.nixlore.dev>
References: <424868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424868#issuecomment-3335607216
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and crash is not occuring

Exactly, people messed up multiple bugs. The initial reporter reports a crash on Wayland (look at issue title and description!). Then some NVIDIA X11 users joined that thread with a completely different bug that stems from NVIDIA drivers, leads to a blank window rather than entire app crash and is workaroundable with `WEBKIT_DISABLE_DMABUF_RENDERER=1`.

> but (!) im getting blank window and this log

Then write this to the linked webkitgtk bug or NVIDIA. As the linked webkitgtk bug was closed as `RESOLVED MOVED` after a NVIDIA developer said they changed driver behavior in 545.
