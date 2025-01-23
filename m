From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucenepp: 3.0.8 -> 3.0.9
Date: Thu, 23 Jan 2025 06:49:22 +0000
Message-ID: <375998.c2608993007@nixpkgs.nixlore.dev>
In-Reply-To: <375998@nixpkgs.nixlore.dev>
References: <375998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375998#issuecomment-2608993007
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although lucenepp can be compiled with boost187, some unit tests fail. In addition, it takes a long time to wait for the fixes to boost (https://github.com/NixOS/nixpkgs/pull/376024) to enter the master branch, so I prefer to pin boost186
