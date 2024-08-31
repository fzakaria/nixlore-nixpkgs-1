From: "RoyDubnium" <RoyDubnium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdiskinfo: add desktop item
Date: Sat, 31 Aug 2024 08:12:02 +0000
Message-ID: <338509.c2322824163@nixpkgs.nixlore.dev>
In-Reply-To: <338509@nixpkgs.nixlore.dev>
References: <338509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338509#issuecomment-2322824163
X-GitHub-Login: RoyDubnium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this necessary? The current version results in a desktop icon already. 
```
result
├── bin
│   └── QDiskInfo
└── share
    ├── applications
    │   └── QDiskInfo.desktop
    └── icons
        └── hicolor
            └── scalable
                └── apps
                    └── QDiskInfo.svg
```
There is already a desktop file stored in the upstream repository at /dist/QDiskInfo.desktop
