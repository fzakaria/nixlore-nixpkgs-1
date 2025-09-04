From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palera1n: init at 2.0.2
Date: Thu, 04 Sep 2025 16:33:06 +0000
Message-ID: <394580.c3254538573@nixpkgs.nixlore.dev>
In-Reply-To: <394580@nixpkgs.nixlore.dev>
References: <394580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394580#issuecomment-3254538573
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also there's issue when running due to `udev` rules that need to be in the system or the tool itself need to run with elevated privileges to access the USB.

you can include udev rules yourself, i did https://github.com/NixOS/nixpkgs/pull/434907 recently with such thing
