From: "nstgc-prtrt" <nstgc-prtrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: change wrapGAppsHook to makeWrapper
Date: Fri, 29 Mar 2024 17:06:46 +0000
Message-ID: <284788.c2027501689@nixpkgs.nixlore.dev>
In-Reply-To: <284788@nixpkgs.nixlore.dev>
References: <284788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284788#issuecomment-2027501689
X-GitHub-Login: nstgc-prtrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar It seems that this did break file dialogs. Crashes with `(qq:14508): GLib-GIO-ERROR **: 13:00:32.297: No GSettings schemas are installed on the system` as would be fixed by `wrapGAppsHook`.
