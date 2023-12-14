From: "nifoc" <nifoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: 8.4 -> 8.5
Date: Thu, 14 Dec 2023 18:14:07 +0000
Message-ID: <271141.c1856353075@nixpkgs.nixlore.dev>
In-Reply-To: <271141@nixpkgs.nixlore.dev>
References: <271141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271141#issuecomment-1856353075
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR broke `signald` for me. It builds fine, but running it crashes with:

```
Dec 14 18:00:51 tanker systemd[1]: Started A daemon for interacting with the Signal Private Messenger.
Dec 14 18:00:51 tanker signald[3635302]: Error: LinkageError occurred while loading main class io.finn.signald.Main
Dec 14 18:00:51 tanker signald[3635302]:         java.lang.UnsupportedClassVersionError: io/finn/signald/Main has been compiled by a more recent version of the Java Runtime (class file version 65.0), this version of the Java Runtime only recognizes class file versions up to 61.0
```
