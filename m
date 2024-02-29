From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Thu, 29 Feb 2024 11:34:17 +0000
Message-ID: <286522.c1970944764@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1970944764
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The decorations highlight crash is upstream and should be fixed in 6.0.1 (soon(tm)). For KWin scripts, I'm guessing you also need to override the kpackage input to point to the the KF6 version.
