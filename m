From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fastjet: re-init at 3.4.2.1
Date: Thu, 09 Jan 2025 00:28:33 +0000
Message-ID: <370858.c2578944699@nixpkgs.nixlore.dev>
In-Reply-To: <370858@nixpkgs.nixlore.dev>
References: <370858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370858#issuecomment-2578944699
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.fastjet` fails on darwin because of a regression with building `fastjet`, let's deal with that separately.
