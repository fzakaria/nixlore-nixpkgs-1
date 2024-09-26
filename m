From: "wojciech-kulik" <wojciech-kulik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages: update
Date: Thu, 26 Sep 2024 22:32:19 +0000
Message-ID: <287917.c2378052114@nixpkgs.nixlore.dev>
In-Reply-To: <287917@nixpkgs.nixlore.dev>
References: <287917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287917#issuecomment-2378052114
X-GitHub-Login: wojciech-kulik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam  I noticed that this PR downgraded `xcodeproj` package from:
```
    version = "1.23.0";
```
to
```
    version = "0.28.2";
```

Why? Now this package is not up-to-date and contains ancient version.
