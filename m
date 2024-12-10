From: "vhsconnect" <vhsconnect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X11 not starting after upgrade to 24.11
Date: Tue, 10 Dec 2024 10:26:14 +0000
Message-ID: <361095.c2531139644@nixpkgs.nixlore.dev>
In-Reply-To: <361095@nixpkgs.nixlore.dev>
References: <361095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361095#issuecomment-2531139644
X-GitHub-Login: vhsconnect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those experiencing the issue outside of vmware - be sure to remove this intel driver
```nix
{
    services.xserver.videoDrivers =  [ "intel" ];
}
