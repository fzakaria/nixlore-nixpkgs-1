From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keybase: 6.0.2 -> 6.2.4; keybase-gui: 6.0.2 -> 6.2.4; backport to 23.05
Date: Tue, 16 Jan 2024 15:50:51 +0000
Message-ID: <279435.c1894020524@nixpkgs.nixlore.dev>
In-Reply-To: <279435@nixpkgs.nixlore.dev>
References: <279435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279435#issuecomment-1894020524
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
meta = {
...
  broken = stdenv.isDarwin && stdenv.isx86_64;
...
};
```
