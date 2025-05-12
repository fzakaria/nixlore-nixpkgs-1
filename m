From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: 2.4.2 -> 2.5.1, build from source, disable telemetry by default
Date: Mon, 12 May 2025 08:34:00 +0000
Message-ID: <406376.c2871451388@nixpkgs.nixlore.dev>
In-Reply-To: <406376@nixpkgs.nixlore.dev>
References: <406376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406376#issuecomment-2871451388
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This turned into a side quest of properly building mongosh from source, since the sources are in typescript, but they are transformed into javascript before uploading to npm.
