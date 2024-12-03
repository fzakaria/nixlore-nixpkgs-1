From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: Add back gstreamer plugins
Date: Tue, 03 Dec 2024 07:22:59 +0000
Message-ID: <361351.r2474775606@nixpkgs.nixlore.dev>
In-Reply-To: <361351@nixpkgs.nixlore.dev>
References: <361351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361351#pullrequestreview-2474775606
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you! When I refactored the whole expression and removed some unnecessary dependencies I forgot to add the gstreamer plugins again because the build with the new meson build system wasn't failing.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
