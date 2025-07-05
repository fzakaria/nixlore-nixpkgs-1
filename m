From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Sat, 05 Jul 2025 21:34:19 +0000
Message-ID: <406638.rc2187762075@nixpkgs.nixlore.dev>
In-Reply-To: <406638.patch.5c3b43ab65a7@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev> <406638.patch.5c3b43ab65a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#discussion_r2187762075
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/0002-scripts-external-executable-calls.patch b/pkgs/by-name/xe/xen/0002-scripts-external-executable-calls.patch
> @@ -0,0 +1,2572 @@
> [...]
> + tools/hotplug/Linux/vif-openvswitch           |  16 +-
> + tools/hotplug/Linux/vif-route                 |   8 +-
> + tools/hotplug/Linux/vif-setup.in              |   2 +-
> + tools/hotplug/Linux/vscsi                     |   2 +-
> + tools/hotplug/Linux/xen-hotplug-common.sh.in  |   8 +-
> + tools/hotplug/Linux/xen-network-common.sh     |  40 +--
> + tools/hotplug/Linux/xendomains.in             | 240 +++++++++---------
> + 33 files changed, 432 insertions(+), 432 deletions(-)

That's actually not too bad. We could make the patch smaller by including less context, but I'm actually not fussed.
