From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swayosd: New version isn't backwards compatible and doesn't work out of the box
Date: Thu, 11 Jan 2024 14:44:41 +0000
Message-ID: <280041.c1887335600@nixpkgs.nixlore.dev>
In-Reply-To: <280041@nixpkgs.nixlore.dev>
References: <280041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280041#issuecomment-1887335600
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick response; this is what I get when I try this out:

```console
~
❯ swayosd-server
SwayOSD LibInput Backend isn't available, waiting...
```
so I tried this:
```console
~
❯ swayosd-libinput-backend
Error: org.freedesktop.DBus.Error.AccessDenied: Connection ":1.2415" is not allowed to own the service "org.erikreider.swayosd" due to security policies in the configuration file
```

What am I missing?
