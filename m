From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: build from source
Date: Tue, 07 Jan 2025 17:26:02 +0000
Message-ID: <368138.c2575853240@nixpkgs.nixlore.dev>
In-Reply-To: <368138@nixpkgs.nixlore.dev>
References: <368138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368138#issuecomment-2575853240
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> legacy will not change in the future

Legacy does change once in a while:

https://github.com/Martichou/rquickshare/commits/master/app/legacy
https://github.com/Martichou/rquickshare/commits/master/app/main

Upstream tries to keep them in sync in terms of functionality, because v2 tauri introduces regressions for someone and at the same time fixes bugs for others.
