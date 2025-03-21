From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: 2.6.0 -> 2.6.6; add darwin support; modernize
Date: Fri, 21 Mar 2025 20:36:28 +0000
Message-ID: <332358.c2744397156@nixpkgs.nixlore.dev>
In-Reply-To: <332358@nixpkgs.nixlore.dev>
References: <332358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332358#issuecomment-2744397156
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Adding `-Wl,-export_dynamic` to the `LDFLAGS` on Darwin (in the `rack-minimize-vendoring.patch`) resolves the issue 😃~~

I tested the wrong app-bundle on acciddent 😢
