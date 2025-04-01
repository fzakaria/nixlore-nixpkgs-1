From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 01 Apr 2025 20:19:36 +0000
Message-ID: <388463.c2770590415@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-2770590415
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

more progress; removed options - as of writing - are:

```
protocols
extraConfig
pluginSettings
enableQuota
quotaPort
quotaGlobalPerUser
sieve.plugins
sieve.extensions
sieve.globalExtensions
```

the sieve options are still on my todo list

tested the current options / config generator briefly with 2.4, will test 2.3 & more thoroughly probably next weekend
