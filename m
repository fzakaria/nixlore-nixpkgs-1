From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 4.4.5 -> 4.4.6
Date: Thu, 17 Apr 2025 06:44:59 +0000
Message-ID: <399365.r2774747110@nixpkgs.nixlore.dev>
In-Reply-To: <399365@nixpkgs.nixlore.dev>
References: <399365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399365#pullrequestreview-2774747110
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

might be a me problem but when running wireshark I get this error:
```
➜  ~ /nix/store/c5grj4qhzgpbrwljniv7pvy8wq8k1n5v-wireshark-qt-4.4.6/bin/wireshark
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
 ** (wireshark:9759) 08:43:02.048787 [GUI ERROR] -- Cannot mix incompatible Qt library (6.8.2) with this library (6.9.0)
 ** (wireshark:9759) Aborting on fatal log level exception
[1]    9759 IOT instruction (core dumped)  /nix/store/c5grj4qhzgpbrwljniv7pvy8wq8k1n5v-wireshark-qt-4.4.6/bin/wireshark
```

tshark works fine works though, so I would approve if anyone knows if the prior error is a me problem
