From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden: add meta.mainProgram
Date: Sun, 12 Nov 2023 08:09:18 +0000
Message-ID: <266966.c1807050770@nixpkgs.nixlore.dev>
In-Reply-To: <266966@nixpkgs.nixlore.dev>
References: <266966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266966#issuecomment-1807050770
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be split into two commits. One for each packages with the format:
```<package-name>: add meta.mainProgram```
Otherwise the changes look fine and I would suggest that you change the title of the pr so it better matches the commit message.
