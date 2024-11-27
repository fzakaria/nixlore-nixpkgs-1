From: "hammad-r-javed" <hammad-r-javed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: twigate package displays error `No such file or directory (os error 2)` when doing `sudo twingate setup`
Date: Wed, 27 Nov 2024 21:40:35 +0000
Message-ID: <278219.c2504810180@nixpkgs.nixlore.dev>
In-Reply-To: <278219@nixpkgs.nixlore.dev>
References: <278219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278219#issuecomment-2504810180
X-GitHub-Login: hammad-r-javed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, enabling the twingate service worked for me (found that tidbit on a nixOS forum thread). I added the following to my nixOS config:
```
services.twingate.enable = true;
```

Hope that helps!
