From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 254.6 -> 255.2
Date: Tue, 16 Jan 2024 22:01:55 +0000
Message-ID: <265951.c1894587950@nixpkgs.nixlore.dev>
In-Reply-To: <265951@nixpkgs.nixlore.dev>
References: <265951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265951#issuecomment-1894587950
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  But first, can we bump to 255.2?

Done

Changes of the last force push:

- Use finalAttrs to refer to the qrencode package instead of pulling it in as a callPackage input
- Inlcude the timesync patch that was on staging and now has reached master
