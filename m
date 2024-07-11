From: "Airradda" <Airradda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: 0.21.0 -> 0.21.1
Date: Thu, 11 Jul 2024 06:39:36 +0000
Message-ID: <326234.c2222149462@nixpkgs.nixlore.dev>
In-Reply-To: <326234@nixpkgs.nixlore.dev>
References: <326234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326234#issuecomment-2222149462
X-GitHub-Login: Airradda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The test failure on x86_64-linux should probably investigated.

The Xorg VM doesn't make it to the settings page after sending `ctrl+comma`. However, this looks like it started before [freetube: 0.20.0 -> 0.21.0 #321423](https://github.com/NixOS/nixpkgs/pull/321423/checks?check_run_id=26502415879) but after [freetube: 0.19.2 -> 0.20.0 #301533](https://github.com/NixOS/nixpkgs/pull/301533/checks?check_run_id=23443485997).
