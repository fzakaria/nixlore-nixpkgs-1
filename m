From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastapi-dls: init
Date: Mon, 09 Dec 2024 14:04:56 +0000
Message-ID: <358647.c2528056001@nixpkgs.nixlore.dev>
In-Reply-To: <358647@nixpkgs.nixlore.dev>
References: <358647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358647#issuecomment-2528056001
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently getting 400 error when running it on NixOS:
```
INFO:     192.168.9.21:0 - "POST /auth/v1/code HTTP/1.1" 200 OK
INFO:     192.168.9.21:0 - "POST /auth/v1/token HTTP/1.1" 400 Bad Request
```
I tried various method to dump the bad request body but none of them worked. At this point I'm stuck.
Some logs can be found on the Discord: https://discord.com/channels/829786927829745685/830510800614719539/1314851346859429909
