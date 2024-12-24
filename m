From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: fix updateScript eval
Date: Tue, 24 Dec 2024 21:48:50 +0000
Message-ID: <367950.c2561465173@nixpkgs.nixlore.dev>
In-Reply-To: <367950@nixpkgs.nixlore.dev>
References: <367950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367950#issuecomment-2561465173
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still doesn't work properly, as running it fails. 5.1.0 is not a release version, but a development one. 

I've opened a PR that works correctly here: https://github.com/NixOS/nixpkgs/pull/368007
