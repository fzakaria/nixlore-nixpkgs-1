From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {emojione, hackneyed}: Disable on Darwin
Date: Sun, 22 Sep 2024 01:11:26 +0000
Message-ID: <343353.c2365398793@nixpkgs.nixlore.dev>
In-Reply-To: <343353@nixpkgs.nixlore.dev>
References: <343353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343353#issuecomment-2365398793
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, due to requiring access to the system UI settings. Also, the use of `xcursorgen` in `hackneyed` renders it incompatible with darwin. (`xcursorgen` isn't supported there.)
