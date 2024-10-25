From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: use makeShellWrapper instead of makeWrapper
Date: Fri, 25 Oct 2024 08:32:36 +0000
Message-ID: <351097.c2437208319@nixpkgs.nixlore.dev>
In-Reply-To: <351097@nixpkgs.nixlore.dev>
References: <351097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351097#issuecomment-2437208319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sometimes it is beneficial to switch it in overlay to makeBinaryWrapper, but gzip is injecting shell expansion that doesn't work binary wrapper.

You can always override in the overlay. Why isn't that enough here?
