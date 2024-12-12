From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine module - tray icon not loading and apps.json created as read-only.
Date: Thu, 12 Dec 2024 03:10:52 +0000
Message-ID: <361790.c2537711342@nixpkgs.nixlore.dev>
In-Reply-To: <361790@nixpkgs.nixlore.dev>
References: <361790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361790#issuecomment-2537711342
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@velen2077 please try #364438 -- I drafted for now because there is an unrelated issue with the NixOS test that I want to try to get in as well. For what it's worth `xdg-open` doesn't work for me still with `CAP_SYS_ADMIN` running as a service, but it does work when I run Sunshine as an application.
