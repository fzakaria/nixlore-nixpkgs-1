From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: Setup failed for dependencies: ['map']
Date: Fri, 27 Sep 2024 03:57:32 +0000
Message-ID: <342726.c2378353058@nixpkgs.nixlore.dev>
In-Reply-To: <342726@nixpkgs.nixlore.dev>
References: <342726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342726#issuecomment-2378353058
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndreasBVB 

Here is my config:

```nix
    services.home-assistant.lovelaceConfigWritable = false;
    services.home-assistant.lovelaceConfig = {
      title = "My Awesome Home (111)";
      views = [ {
        title = "Example (222)";
        cards = [ {
          type = "markdown";
          title = "Lovelace (333)";
          content = "Welcome to your **Lovelace UI**. (444)";
        } ];
      } ];
    };
```

Seems like there is nothing to delete for me..
