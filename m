From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-mpv-shim: 2.7.0.post2 -> 2.8.0
Date: Mon, 10 Jun 2024 19:03:26 +0000
Message-ID: <318155.c2159096026@nixpkgs.nixlore.dev>
In-Reply-To: <318155@nixpkgs.nixlore.dev>
References: <318155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318155#issuecomment-2159096026
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like jellyfin-mpv-shim is broken on unstable, might need a `python3Packages.mpv` upgrade: https://github.com/jaseg/python-mpv/commit/d96eaf7e64f1063ae16f88abfaa14c2997b3291d

With the jellyfin-mpv-shim from this PR and from master, I get this error:

```
2024-06-10 20:52:20,772 [   ERROR] mpv: main: Command loadfile: argument index can't be parsed: option requires parameter.
```

I'll try with to do the `python3Packages.mpv` upgrade
