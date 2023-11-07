From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] athens: init at 0.12.1
Date: Tue, 07 Nov 2023 13:56:28 +0000
Message-ID: <265349.r1717750498@nixpkgs.nixlore.dev>
In-Reply-To: <265349@nixpkgs.nixlore.dev>
References: <265349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265349#pullrequestreview-1717750498
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm. With the last changes, the module seems to have good default, I've tested

```nix
services.athens.enable = true;
environment.variables = {
    GOPROXY = "http://localhost:3000";
};
```

Reviewed-by: katexochen <katexochen@users.noreply.github.com>
