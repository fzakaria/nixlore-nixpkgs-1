From: "iclanzan" <iclanzan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gsconnect: 55 -> 56
Date: Sun, 28 Jan 2024 01:18:23 +0000
Message-ID: <269668.c1913398180@nixpkgs.nixlore.dev>
In-Reply-To: <269668@nixpkgs.nixlore.dev>
References: <269668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269668#issuecomment-1913398180
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it didn’t work at the time I made the original comment, this works now:
```
environment.systemPackages = [ pkgs.gnomeExtensions.gsconnect ];
```
