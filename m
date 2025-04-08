From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cfssl: Add Disable Option
Date: Tue, 08 Apr 2025 09:10:14 +0000
Message-ID: <393943.c2785762862@nixpkgs.nixlore.dev>
In-Reply-To: <393943@nixpkgs.nixlore.dev>
References: <393943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393943#issuecomment-2785762862
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to use : 

```
services.cfssl = {
    enable = true;
    address = "0.0.0.0";
    port = 8888;
    ca = "${cfsslDataDir}/ca.pem";
    caKey = "file:${cfsslDataDir}/ca-key.pem";
    configFile = "${cfsslDataDir}/config.json";
    dbConfig = "${cfsslDataDir}/db-config.json";
    disable = "init,newkey,bundle,revoke";
  };
```
