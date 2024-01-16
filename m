From: "andersrh" <andersrh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: add QtWayland and certifi
Date: Tue, 16 Jan 2024 03:56:22 +0000
Message-ID: <281200.c1893033399@nixpkgs.nixlore.dev>
In-Reply-To: <281200@nixpkgs.nixlore.dev>
References: <281200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281200#issuecomment-1893033399
X-GitHub-Login: andersrh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR is missing motivation for both changes. Why is QtWayland needed? Why is certifi needed?

QtWayland is added so that Electrum will work natively on Wayland. If you try to launch it on Wayland without QtWayland, you will get an error saying that QT couldn't find a module for Wayland.

Certifi is added, because it's specified as a requirement for Electrum in their requirements.txt file here: https://github.com/spesmilo/electrum/blob/4.4.6/contrib/requirements/requirements.txt
