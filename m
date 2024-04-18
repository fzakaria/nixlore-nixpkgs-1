From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-tasks: init at 0-unstable-2024-04-30
Date: Thu, 18 Apr 2024 08:36:00 +0000
Message-ID: <305008.c2063330054@nixpkgs.nixlore.dev>
In-Reply-To: <305008@nixpkgs.nixlore.dev>
References: <305008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305008#issuecomment-2063330054
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When adding a new item to a list, the application crashes:
```
thread 'main' panicked at src/content.rs:121:40:
invalid SecondaryMap key used
```
