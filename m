From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mattermostLatest: init at 10.4.1; mattermost: 9.11.6 -> 9.11.7
Date: Mon, 13 Jan 2025 08:24:21 +0000
Message-ID: <373113.c2586470710@nixpkgs.nixlore.dev>
In-Reply-To: <373113@nixpkgs.nixlore.dev>
References: <373113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373113#issuecomment-2586470710
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like an empty result? In any case I think it's just a `nix-build -A mattermostLatest`

```
nix-build -A mattermostLatest && ls -lhLS result/
/nix/store/zspzwzcf4mvq44szgchvvah3xl1qzb0k-mattermost-10.3.1
total 52K
dr-xr-xr-x 8 root root  28K Jan  1  1970 client
dr-xr-xr-x 2 root root 4.0K Jan  1  1970 bin
dr-xr-xr-x 2 root root 4.0K Jan  1  1970 config
dr-xr-xr-x 2 root root 4.0K Jan  1  1970 fonts
dr-xr-xr-x 2 root root 4.0K Jan  1  1970 i18n
dr-xr-xr-x 3 root root 4.0K Jan  1  1970 templates
```

Package built. Can `nixosTests.mattermost` be applied to this as well?

EDIT: Okay, I think you already mentioned that in the description. Otherwise, I'm good with this PR. Nice!
