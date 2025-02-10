From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLinux: allows overriding the default defconfig file
Date: Mon, 10 Feb 2025 20:12:51 +0000
Message-ID: <380281.c2649132462@nixpkgs.nixlore.dev>
In-Reply-To: <380281@nixpkgs.nixlore.dev>
References: <380281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380281#issuecomment-2649132462
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's the point, ASUS_WMI must depend on some thing that is unset or disabled which cause the conflict, the patched KConfig of ASUS module will not select all dependecy of ASUS. You have to set it manualy via extraConfig.
