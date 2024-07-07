From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdkaac: 1.0.5 -> 1.0.6
Date: Sun, 07 Jul 2024 09:55:24 +0000
Message-ID: <312551.r2161826383@nixpkgs.nixlore.dev>
In-Reply-To: <312551@nixpkgs.nixlore.dev>
References: <312551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312551#pullrequestreview-2161826383
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested
```
./result/bin/fdkaac -p5 -b64  ~/Music/sample1.WAV
./result/bin/fdkaac -m3 ~/Music/sample1.WAV
```

with samples from https://filesampleshub.com/format/audio/wav

Output file sounds good.

Reviewed-by: JohnAZoidberg <JohnAZoidberg@users.noreply.github.com>
