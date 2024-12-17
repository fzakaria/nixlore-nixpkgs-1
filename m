From: "xaiyadev" <xaiyadev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modules/firefly-iii: dormant cache prevents updating
Date: Tue, 17 Dec 2024 23:33:07 +0000
Message-ID: <346864.c2549895182@nixpkgs.nixlore.dev>
In-Reply-To: <346864@nixpkgs.nixlore.dev>
References: <346864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346864#issuecomment-2549895182
X-GitHub-Login: xaiyadev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, but that was the problem!
If dataDir is specified the cache folder wont be created

Removing Datadir solved it for me...
Hope they can fix this soon, would love to set the DataDir into a 2nd Disk
