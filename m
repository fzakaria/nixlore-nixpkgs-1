From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.oxygen: fix build
Date: Thu, 29 Feb 2024 18:51:02 +0000
Message-ID: <292377.c1971758177@nixpkgs.nixlore.dev>
In-Reply-To: <292377@nixpkgs.nixlore.dev>
References: <292377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292377#issuecomment-1971758177
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no Oxygen theme for Qt6, so building the Qt5 variant from an otherwise Qt6 package set doesn't really make sense. You can keep using the 5.27 version of the Oxygen style if you want it for Qt5 apps.
