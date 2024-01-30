From: "ImBearChild" <ImBearChild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt: Newly introduced QML import mechanism breaks KDE application
Date: Tue, 30 Jan 2024 08:27:43 +0000
Message-ID: <284912.c1916309637@nixpkgs.nixlore.dev>
In-Reply-To: <284912@nixpkgs.nixlore.dev>
References: <284912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284912#issuecomment-1916309637
X-GitHub-Login: ImBearChild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it work if you add `qqc2-breeze-style` and `qqc2-desktop-style` to `environment.systemPackages`?

It works. QML components render normally now, under both Breeze and Kvantum themes .
