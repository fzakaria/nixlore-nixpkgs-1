From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixf-diagnose: init at 0.1.2
Date: Tue, 13 May 2025 07:59:23 +0000
Message-ID: <406649.c2875443332@nixpkgs.nixlore.dev>
In-Reply-To: <406649@nixpkgs.nixlore.dev>
References: <406649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406649#issuecomment-2875443332
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther Thank you for your advice, I added the flags support in nixf-diagnose. I can verify that it works under 

```nix
        settings.formatter.nixf-diagnose = {
          command = "nixf-diagnose";
          options = [ ];
          includes = [ "*.nix" ];
          priority = 1;
        };
```

However there are two many cases catched in this repo, is it feasible to enable this progressively?
