From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wagtail-modeladmin: init at 2.0.0
Date: Sun, 17 Dec 2023 23:56:08 +0000
Message-ID: <267816.c1859330658@nixpkgs.nixlore.dev>
In-Reply-To: <267816@nixpkgs.nixlore.dev>
References: <267816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267816#issuecomment-1859330658
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 267816` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python310Packages.wagtail-localize
- python310Packages.wagtail-localize.dist
- python310Packages.wagtail-modeladmin
- python310Packages.wagtail-modeladmin.dist
- python311Packages.wagtail-localize
- python311Packages.wagtail-localize.dist
- python311Packages.wagtail-modeladmin
- python311Packages.wagtail-modeladmin.dist
```
error: builder for '/nix/store/hx0kzg7arswbjki923m08jrxkqyz9q4y-python3.10-wagtail-modeladmin-1.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > * Getting build dependencies for wheel...
       >
       > ERROR Missing dependencies:
       >        Wagtail>=5.0
       >        django-taggit<5.0,>=2.0
```
