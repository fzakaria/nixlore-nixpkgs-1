From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: 904-beta-c -> 9.5.1
Date: Sun, 24 Dec 2023 15:06:10 +0000
Message-ID: <276087.c1868537725@nixpkgs.nixlore.dev>
In-Reply-To: <276087@nixpkgs.nixlore.dev>
References: <276087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276087#issuecomment-1868537725
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently on Darwin it tries to run `sysctl`? Should we restrict platforms or maybe add badPlatforms?
