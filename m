From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling Geoclue2 should enable services.avahi
Date: Thu, 30 Jan 2025 22:54:58 +0000
Message-ID: <329522.c2625783711@nixpkgs.nixlore.dev>
In-Reply-To: <329522@nixpkgs.nixlore.dev>
References: <329522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329522#issuecomment-2625783711
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe NMEA should be disabled by default, since most desktops & laptops don't have GPS tracking.

NMEA backend is not for GPS hardware in desktops/laptops but for getting NMEA data from an Android phone on the same network, that's why it needs avahi. It's very useful I would say, you just need to install an app called "Share GPS" and connect the phone to the same Wi-Fi network as your desktop/laptop.
