From: "imoBooze" <imoBooze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cantata
Date: Thu, 31 Oct 2024 00:05:17 +0000
Message-ID: <348972.c2448703509@nixpkgs.nixlore.dev>
In-Reply-To: <348972@nixpkgs.nixlore.dev>
References: <348972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348972#issuecomment-2448703509
X-GitHub-Login: imoBooze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to override the current package to build against ffmpeg 6? 

Update:
The package builds successfully after overriding with:
```
environment.systemPackages = with pkgs; [ 
  (cantata.override {
    ffmpeg = ffmpeg_6-headless; 
  })
];
```
