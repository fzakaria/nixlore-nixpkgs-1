From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: patch to fix libobs.po on arm64
Date: Thu, 18 Jan 2024 14:57:33 +0000
Message-ID: <275221.c1898639398@nixpkgs.nixlore.dev>
In-Reply-To: <275221@nixpkgs.nixlore.dev>
References: <275221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275221#issuecomment-1898639398
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading the linked issues PR, this looks good. I'm wondering however why the second hunk from https://git.alpinelinux.org/aports/tree/community/obs-studio/broken-config.patch?id=a92887564dcc65e07b6be8a6224fda730259ae2b is not needed.
