From: "KamWithK" <KamWithK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: add credentials file option
Date: Sun, 02 Feb 2025 05:28:00 +0000
Message-ID: <356919.c2629250581@nixpkgs.nixlore.dev>
In-Reply-To: <356919@nixpkgs.nixlore.dev>
References: <356919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356919#issuecomment-2629250581
X-GitHub-Login: KamWithK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested without my PR and I get the same permission problems when trying to access a home folder when running as my own user so I think that is a separate regression to the service

```
Feb 02 11:21:50 gigatop navidrome[38309]: time="2025-02-02T11:21:50+11:00" level=error msg="Error stating dir" error="stat /home/kamwithk/Music/: no such file or directory" path=/home/kamwithk/Music/
```
