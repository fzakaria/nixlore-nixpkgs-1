From: "jkoking" <jkoking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordic: pkg installs plasma styles to the wrong directory
Date: Thu, 15 Feb 2024 19:11:43 +0000
Message-ID: <288963.c1947016207@nixpkgs.nixlore.dev>
In-Reply-To: <288963@nixpkgs.nixlore.dev>
References: <288963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288963#issuecomment-1947016207
X-GitHub-Login: jkoking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation says plasma styles go in `plasma/look-and-feel/desktoptheme`

- documentation in questions: https://develop.kde.org/docs/plasma/theme/theme-details/

 - I made this pull request because the Nordic plasma style did not appear in system settings /appearance/ plasma style

 -  My previous commit added the Nordic themes to plasma styles but it also remove them from the global themes and splash screen tabs I'm trying to figure out how to fix this
