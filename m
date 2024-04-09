From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.firefox.nativeMessagingHosts not working
Date: Tue, 09 Apr 2024 14:21:57 +0000
Message-ID: <281710.c2045304712@nixpkgs.nixlore.dev>
In-Reply-To: <281710@nixpkgs.nixlore.dev>
References: <281710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281710#issuecomment-2045304712
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
    programs.firefox = {
      enable = true;
      nativeMessagingHosts.packages = [ pkgs.tridactyl-native ];
    };

```

then?
