From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/qt: refresh
Date: Thu, 08 Feb 2024 07:00:41 +0000
Message-ID: <287169.c1933464369@nixpkgs.nixlore.dev>
In-Reply-To: <287169@nixpkgs.nixlore.dev>
References: <287169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287169#issuecomment-1933464369
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whether we want to recommend taking `qtbase` or `qt6` is kind of debatable, but I think I do prefer the `qt6` approach, since it works better with `pkgs/by-name`, multiversioning within the same major Qt version is gone, and splicing works properly on it now.
