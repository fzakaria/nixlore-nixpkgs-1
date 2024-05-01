From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] blanket: 0.6.0 -> 0.7.0
Date: Wed, 01 May 2024 06:56:22 +0000
Message-ID: <308159.r2033131896@nixpkgs.nixlore.dev>
In-Reply-To: <308159@nixpkgs.nixlore.dev>
References: <308159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308159#pullrequestreview-2033131896
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`blueprint-compiler` needs to be added to the native build dependencies.

```log
       > Host machine cpu family: x86_64
       > Host machine cpu: x86_64
       > Program blueprint-compiler found: NO
       >
       > data/resources/meson.build:4:12: ERROR: Program 'blueprint-compiler' not found or not executable
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
```
