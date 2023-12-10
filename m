From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] yt-dlp: 2023.10.13 -> 2023.11.14
Date: Sun, 10 Dec 2023 01:49:13 +0000
Message-ID: <267565.c1848829514@nixpkgs.nixlore.dev>
In-Reply-To: <267565@nixpkgs.nixlore.dev>
References: <267565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267565#issuecomment-1848829514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails because of
```
       > ERROR: No matching distribution found for requests<3,>=2.31.0
```
