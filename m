From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.azure-mgmt-relay: fix msrest dependency
Date: Fri, 06 Dec 2024 06:20:36 +0000
Message-ID: <362152.c2522233384@nixpkgs.nixlore.dev>
In-Reply-To: <362152@nixpkgs.nixlore.dev>
References: <362152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362152#issuecomment-2522233384
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting this in particular because it fixes a package. (I probably won't backport others that don't fix a build, because the main purpose of removing these stray dependencies is to eventually drop `msrestazure`.)
