From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: add StartupWMClass for .desktop file
Date: Thu, 29 May 2025 15:17:06 +0000
Message-ID: <412108.c2919724555@nixpkgs.nixlore.dev>
In-Reply-To: <412108@nixpkgs.nixlore.dev>
References: <412108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412108#issuecomment-2919724555
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer for this to be a proper patch (you can check in the source where the desktop file is created and patch that file) so it fails once it is adopted in upstream, as otherwise this might linger forever.
