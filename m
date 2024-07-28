From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nvidia: drop nvidia-vaapi-driver from 32bit drivers
Date: Sun, 28 Jul 2024 02:39:19 +0000
Message-ID: <330455.r2203256274@nixpkgs.nixlore.dev>
In-Reply-To: <330455@nixpkgs.nixlore.dev>
References: <330455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330455#pullrequestreview-2203256274
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nvidia-vaapi-driver` is designed to work with Firefox specifically. It is known to work with recent versions of `mpv` but Chromium will not work. See https://github.com/elFarto/nvidia-vaapi-driver. I think there is no use in having this available on i686.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
