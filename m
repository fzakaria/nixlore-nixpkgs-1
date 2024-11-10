From: "fpf3" <fpf3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Battery drains quickly in s2idle sleep mode
Date: Sun, 10 Nov 2024 20:42:58 +0000
Message-ID: <299464.c2466910733@nixpkgs.nixlore.dev>
In-Reply-To: <299464@nixpkgs.nixlore.dev>
References: <299464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299464#issuecomment-2466910733
X-GitHub-Login: fpf3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the same kernel params line, and it didn't seem to have the desired effect.

It *does* print `PM: suspend entry (deep)`, but...

```
[  125.752104] PM: suspend entry (deep)
[  125.752108] PM: suspend exit
[  125.752127] PM: suspend entry (s2idle)
[  131.601924] PM: suspend exit
```

So, it enters deep sleep, then immediately exits? Were you seeing this behavior as well @tobiasBora ?
