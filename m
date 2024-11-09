From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg-livepeer: init at 7.0.1; livepeer: 0.5.20 -> 0.8.0
Date: Sat, 09 Nov 2024 23:21:35 +0000
Message-ID: <354396.c2466499875@nixpkgs.nixlore.dev>
In-Reply-To: <354396@nixpkgs.nixlore.dev>
References: <354396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354396#issuecomment-2466499875
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu So now I switch to source tree because it's much easier to use. I just see [jellyfin-ffmpeg](https://search.nixos.org/packages?channel=unstable&show=jellyfin-ffmpeg&from=0&size=50&sort=relevance&type=packages&query=ffmpeg) use ffmpeg-full. I will try to use ffmpeg directly later. I don't think use overrideAttrs to override meta will cause any problems. source and version are override by `ffmpeg.override`
