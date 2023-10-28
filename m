From: "rouven0" <rouven0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgmatic: fix deprecation warning check failed
Date: Sat, 28 Oct 2023 13:20:51 +0000
Message-ID: <262084.r1702789079@nixpkgs.nixlore.dev>
In-Reply-To: <262084@nixpkgs.nixlore.dev>
References: <262084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262084#pullrequestreview-1702789079
X-GitHub-Login: rouven0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm; Warning comes as expected when location is set and disappears when the location option is not set.

Updated configuration builds successfully and the generated config file looks good too :)

```nix
$ borgmatic config validate -c result/etc/borgmatic/config.yaml

summary:
All configuration files are valid
```

Reviewed-by: rouven0 <rouven0@users.noreply.github.com>
