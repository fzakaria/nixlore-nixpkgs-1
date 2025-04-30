From: "dragospe" <dragospe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss_4: add `watchman` run-time dependency
Date: Wed, 30 Apr 2025 07:29:13 +0000
Message-ID: <402874.c2841066678@nixpkgs.nixlore.dev>
In-Reply-To: <402874@nixpkgs.nixlore.dev>
References: <402874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402874#issuecomment-2841066678
X-GitHub-Login: dragospe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough! Are there guidelines of when such a program _should_ be added as an option, i.e., enabling the functionality like:

```nix
nixpkgs.config = {

    tailwindcss_4 = {
        useWatchman = true;
    };

};
```
?
