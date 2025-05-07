From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.urwid-satext: init at 0.8.0-unstable-2023-04-08
Date: Wed, 07 May 2025 15:47:20 +0000
Message-ID: <404373.c2859120126@nixpkgs.nixlore.dev>
In-Reply-To: <404373@nixpkgs.nixlore.dev>
References: <404373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404373#issuecomment-2859120126
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't build the package directly because it's under the `python3Packages` scope, so this means you need to build one of these:
- `python3Packages.urwid-satext` (points to `python312Packages`, see [interpreter aliases](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#building-packages-and-applications-building-packages-and-applications))
- `python312Packages.urwid-satext`
- `python313Packages.urwid-satext`
