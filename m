From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] libinput-gestures: 2.76 -> 2.77
Date: Wed, 30 Oct 2024 00:39:50 +0000
Message-ID: <351818.c2445576569@nixpkgs.nixlore.dev>
In-Reply-To: <351818@nixpkgs.nixlore.dev>
References: <351818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351818#issuecomment-2445576569
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an issue with the base PR, the `rev` change results in a 404 when trying to install the package. Created a PR to fix the issue and should be included with this backport: #352240
