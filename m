From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages: add qtwayland to ensure wayland platform support
Date: Wed, 11 Sep 2024 09:10:13 +0000
Message-ID: <341028.c2343082225@nixpkgs.nixlore.dev>
In-Reply-To: <341028@nixpkgs.nixlore.dev>
References: <341028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341028#issuecomment-2343082225
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the point is to make it more discoverable, e.g. have some `qt.wayland = true;` that would add qtwayland 5 and 6 packages to systemPackages
