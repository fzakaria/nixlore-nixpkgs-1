From: "FredeHoey" <FredeHoey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs - ldconfig warnings
Date: Mon, 25 Nov 2024 12:16:45 +0000
Message-ID: <352717.c2497859335@nixpkgs.nixlore.dev>
In-Reply-To: <352717@nixpkgs.nixlore.dev>
References: <352717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352717#issuecomment-2497859335
X-GitHub-Login: FredeHoey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure. I'm not all too familiar with ldconfig, but it happens when run under CMake. Now that you mention it, a closer look makes it look like it's not a 1-to-1 mapping between compilation units and ldconfig-complaining, but I just ran a build of an esp32 based project, which genenrated the following log

[temp.log](https://github.com/user-attachments/files/17902721/temp.log)

I've put REDACTED instead of the actual elf names, but the idea is there.

This built a single file, however, I'm not sure what happens in the esp-idf framework that could cause this
