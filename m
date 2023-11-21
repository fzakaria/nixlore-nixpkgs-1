From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.imageio: 2.32.0 -> 2.33.0
Date: Tue, 21 Nov 2023 13:32:00 +0000
Message-ID: <268651.c1820933601@nixpkgs.nixlore.dev>
In-Reply-To: <268651@nixpkgs.nixlore.dev>
References: <268651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268651#issuecomment-1820933601
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you find out which test crashes and disable it on darwin?

What is broken en darwin is not `imageio` itself but `python311Packages.av`.
I will try to fix it.
