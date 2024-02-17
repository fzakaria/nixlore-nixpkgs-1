From: "jkoking" <jkoking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordic: pkg installs plasma styles to the wrong directory
Date: Sat, 17 Feb 2024 16:41:05 +0000
Message-ID: <288963.c1950252449@nixpkgs.nixlore.dev>
In-Reply-To: <288963@nixpkgs.nixlore.dev>
References: <288963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288963#issuecomment-1950252449
X-GitHub-Login: jkoking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed, global theme and splash screen now appear i had to move splash, previews and  defaults  back to look-and-feel and put a copy of metadata.desktop  in the directory above. Everything else stays in desktoptheme.
