From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.merkuro: calendar segfaults on launch
Date: Sun, 27 Apr 2025 21:00:46 +0000
Message-ID: <400230.c2833638265@nixpkgs.nixlore.dev>
In-Reply-To: <400230@nixpkgs.nixlore.dev>
References: <400230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400230#issuecomment-2833638265
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't actually find the QML cache directory, but `QML_DISABLE_DISK_CACHE=true` fixed it. I'm using Thunderbird instead anyway, so I'm not particularly bothered.
