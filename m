From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pint: init at 0.51.0
Date: Thu, 28 Dec 2023 13:56:14 +0000
Message-ID: <272939.c1871200122@nixpkgs.nixlore.dev>
In-Reply-To: <272939@nixpkgs.nixlore.dev>
References: <272939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272939#issuecomment-1871200122
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails on Darwin platforms. Please use `platforms.linux`, or use `broken = stdenv.isDarwin`.
