From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.80.0 -> 2.80.2
Date: Thu, 23 May 2024 17:42:20 +0000
Message-ID: <309952.c2127720974@nixpkgs.nixlore.dev>
In-Reply-To: <309952@nixpkgs.nixlore.dev>
References: <309952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309952#issuecomment-2127720974
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also broke some packages for the Lomiri DE. Bisected to https://gitlab.gnome.org/GNOME/glib/-/commit/747e3af9987b37847d7d5acbf882d1ee4a6bd91b, https://gitlab.gnome.org/GNOME/glib/-/merge_requests/4073 fixes the issues.
