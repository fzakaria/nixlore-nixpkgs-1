From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openh264: 2.4.1 -> 2.5.0
Date: Tue, 26 Nov 2024 21:28:14 +0000
Message-ID: <356649.c2501967760@nixpkgs.nixlore.dev>
In-Reply-To: <356649@nixpkgs.nixlore.dev>
References: <356649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356649#issuecomment-2501967760
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke on musl due to -Werror now being forcibly enabled.  Fix is https://github.com/NixOS/nixpkgs/pull/359425.
