From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpvScripts.youtube-chat: refactor
Date: Mon, 10 Mar 2025 17:38:00 +0000
Message-ID: <388473.r2671749556@nixpkgs.nixlore.dev>
In-Reply-To: <388473@nixpkgs.nixlore.dev>
References: <388473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388473#pullrequestreview-2671749556
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output looks suspicous. Wouldn't this conflict with other scripts? (I am not too familiar with all the machinery around mpv scripts)
```
./results/mpvScripts.youtube-chat-x86_64-linux/
└── share
    └── mpv
        └── scripts
            ├── LICENSE
            ├── main.lua
            └── README.md
```
