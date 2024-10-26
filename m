From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] amberol: 0.10.3 -> 2024.1
Date: Sat, 26 Oct 2024 04:49:00 +0000
Message-ID: <344195.c2439338878@nixpkgs.nixlore.dev>
In-Reply-To: <344195@nixpkgs.nixlore.dev>
References: <344195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344195#issuecomment-2439338878
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this update, the background colors from cover art feature seems broken, and the UI is just gray. The flatpak version of Amberol still has the background colors, so I assume there is some missing dependency.

EDIT: Figured it out; after this update, Amberol seems to need the gst plugins in the GST_PLUGIN_SYSTEM_PATH_1_0 session variable.

EDIT: That was not the case; I still have the issue
