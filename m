From: "isiko" <isiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire Microphone detected but no Sound recieved
Date: Tue, 16 Jan 2024 19:12:15 +0000
Message-ID: <271847.c1894356626@nixpkgs.nixlore.dev>
In-Reply-To: <271847@nixpkgs.nixlore.dev>
References: <271847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271847#issuecomment-1894356626
X-GitHub-Login: isiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW: I just tested running `arecord` with my current config and although it was extremely distorted, I got sound data back

Whats interresting though is that it depends on which PCM I pick. 

This records sounds: `arecord -D sysdefault:CARD=USB test.mp3`
But this does not: `arecord -D default -f S16_LE test.mp3`
And this also doesn't `arecord -D pipewire -f S16_LE test.mp3`
