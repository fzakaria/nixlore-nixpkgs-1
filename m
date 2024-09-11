From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages: add qtwayland to ensure wayland platform support
Date: Wed, 11 Sep 2024 11:53:52 +0000
Message-ID: <341028.c2343459776@nixpkgs.nixlore.dev>
In-Reply-To: <341028@nixpkgs.nixlore.dev>
References: <341028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341028#issuecomment-2343459776
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt 5 and Qt 6 have a different NIXPKGS_QT_PLUGIN_PREFIX. In fact this makes adding plugins to systemPackages safer than setting QT_PLUGIN_PATH.
