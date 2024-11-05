From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stopmotion: 0.8.5 -> 0.8.7
Date: Tue, 05 Nov 2024 17:36:53 +0000
Message-ID: <352955.c2457792299@nixpkgs.nixlore.dev>
In-Reply-To: <352955@nixpkgs.nixlore.dev>
References: <352955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352955#issuecomment-2457792299
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having problems grabbing frames:

```
Corrupt JPEG data: 241 extraneous bytes before marker 0xd9
JPEG datastream contains no image
""
""
Corrupt JPEG data: 241 extraneous bytes before marker 0xd9
JPEG datastream contains no image
""
""
Corrupt JPEG data: 241 extraneous bytes before marker 0xd9
JPEG datastream contains no image
""
""
[...]

```

but that also happens on the base branch:

```
JPEG datastream contains no image
Corrupt JPEG data: 241 extraneous bytes before marker 0xd9
JPEG datastream contains no image
Corrupt JPEG data: 241 extraneous bytes before marker 0xd9
JPEG datastream contains no image
[...]
```

I'm not sure if this is a user error (I haven't looked closely into the grabber settings) or an issue with the package, but since this isn't a regression I'll merge this now.
