From: "calops" <calops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD v1.0.0 fails to start - segmentation fault
Date: Sat, 04 Jan 2025 12:25:22 +0000
Message-ID: <366299.c2571273331@nixpkgs.nixlore.dev>
In-Reply-To: <366299@nixpkgs.nixlore.dev>
References: <366299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366299#issuecomment-2571273331
X-GitHub-Login: calops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this in my config if that's what you're asking: 

```
    services.xserver.videoDrivers = [ "nvidia" ];
```

Do I need to check something else beyond that?
