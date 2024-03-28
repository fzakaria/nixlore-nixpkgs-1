From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: init at 2.11.1
Date: Thu, 28 Mar 2024 08:42:00 +0000
Message-ID: <263404.c2024679318@nixpkgs.nixlore.dev>
In-Reply-To: <263404@nixpkgs.nixlore.dev>
References: <263404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263404#issuecomment-2024679318
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Agreed, I think the way to go is:
>
```
nativeMessagingHosts.packages = [ pkgs.firefoxpwa ];
environment.systemPackages = [ pkgs.firefoxpwa ];
```

> For Home Manager I am unsure the Firefox module was changed to match Nixpkgs'.

it works similarly there with this PR:

```
home.packages = [ pkgs.firefoxpwa ];
programs.firefox.nativeMessagingHosts = [ pkgs.firefoxpwa ];
```
