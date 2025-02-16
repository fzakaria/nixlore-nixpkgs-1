From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate: NixOS-only high detector CPU usage when Coral is present
Date: Sun, 16 Feb 2025 20:42:35 +0000
Message-ID: <381280.c2661609282@nixpkgs.nixlore.dev>
In-Reply-To: <381280@nixpkgs.nixlore.dev>
References: <381280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381280#issuecomment-2661609282
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few updates I tried over the last couple of days:

- removing `sound` detection: no effect.
- `go2rtc` as a source for video instead of direct camera feed: no effect.
- changing resolutions to `320:-1` to the `detect` stream: no effect.

Still trying. :) 

![Image](https://github.com/user-attachments/assets/0768feed-0290-45e2-884d-7bd650f22eb7)
