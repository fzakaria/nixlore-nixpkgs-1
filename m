From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alcom: 1.8.2 -> 1.0.1
Date: Wed, 19 Feb 2025 10:32:12 +0000
Message-ID: <368786.c2668219758@nixpkgs.nixlore.dev>
In-Reply-To: <368786@nixpkgs.nixlore.dev>
References: <368786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368786#issuecomment-2668219758
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed my pending changes. I was stuck at the following issue:

```
alcom>     Finished `release` profile [optimized] target(s) in 2m 39s
alcom>     Built application at: /build/source/target/x86_64-unknown-linux-gnu/release/ALCOM
alcom>     Bundling ALCOM_1.0.1_amd64.deb (/build/source/target/x86_64-unknown-linux-gnu/release/bundle/deb/ALCOM_1.0.1_amd64.deb)
alcom>     Error failed to bundle project:
alcom>     - Unable to find a bundled project for the updater
```
