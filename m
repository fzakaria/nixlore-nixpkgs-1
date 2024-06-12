From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuseScore does not detect Muse Sounds Manager
Date: Wed, 12 Jun 2024 20:08:31 +0000
Message-ID: <318210.c2163813362@nixpkgs.nixlore.dev>
In-Reply-To: <318210@nixpkgs.nixlore.dev>
References: <318210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318210#issuecomment-2163813362
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 01:54:00.263 | ERROR | main_thread     | MuseSamplerLibHandler::MuseSamplerLibHandler | Unable to open MuseSampler library, path: libMuseSamplerCoreLib.so

Indeed this line seems suspicious.. And when you run `./result/bin/mscore` version 4.3.2 you don't see it? I didn't find that line in my logs as well...
