From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edfbrowser: init at 2.05
Date: Thu, 28 Dec 2023 17:01:12 +0000
Message-ID: <277155.c1871346120@nixpkgs.nixlore.dev>
In-Reply-To: <277155@nixpkgs.nixlore.dev>
References: <277155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277155#issuecomment-1871346120
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crashed for me on wayland with swayfx tho:
```
qt.qpa.wayland: setGrabPopup called with a parent, QtWaylandClient::QWaylandXdgSurface(0x22d5190) which does not match the current topmost grabbing popup, QtWaylandClient::QWaylandXdgSurface(0x2864850) According to the xdg-shell protocol, this is not allowed. The wayland QPA plugin is currently handling it by setting the parent to the topmost grabbing popup. Note, however, that this may cause positioning errors and popups closing unxpectedly because xdg-shell mandate that child popups close before parents
[destroyed object]: error 3: xdg_surface has never been configured
The Wayland connection experienced a fatal error: Protocol error
```
