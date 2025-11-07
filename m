From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package libmysqlclient fails to install mariadb_config
Date: Fri, 07 Nov 2025 18:25:01 +0000
Message-ID: <282354.c3504118630@nixpkgs.nixlore.dev>
In-Reply-To: <282354@nixpkgs.nixlore.dev>
References: <282354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282354#issuecomment-3504118630
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try this variant:
```nix
  environment.systemPackages = with pkgs; [
    libmysqlclient.dev
  ];
```
