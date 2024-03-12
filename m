From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Lomiri shell package, modules & tests: init
Date: Tue, 12 Mar 2024 12:45:17 +0000
Message-ID: <292872.c1991571657@nixpkgs.nixlore.dev>
In-Reply-To: <292872@nixpkgs.nixlore.dev>
References: <292872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292872#issuecomment-1991571657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Decision: For now, `services.xserver.desktopManager.lomiri` is prolly fine. If there's any developments on the linked PR, then I might change it to `services.desktopManager.lomiri` (although we'd also need a display technology agnostic `services.displayManager.lightdm` for the Wayland `services.displayManager.lightdm.greeters.lomiri`).
> *

FYI https://github.com/NixOS/nixpkgs/pull/291913
