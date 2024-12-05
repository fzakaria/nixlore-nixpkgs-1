From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: init at 1.2.42
Date: Thu, 05 Dec 2024 23:59:41 +0000
Message-ID: <357229.r2483282957@nixpkgs.nixlore.dev>
In-Reply-To: <357229@nixpkgs.nixlore.dev>
References: <357229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357229#pullrequestreview-2483282957
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Module and package LGTM, OfBorg is happy, and the `root` option of the virtualHost appears to be working as expected with

```nix
{
  services.kanboard = {
    enable = true;
    domain = "example.org";
  };
  
  services.nginx.virtualHosts."example.org".root = "/foo/bar";
}
```

Thanks for all your work here! Feel free to ping me again in a couple days if there are no other reviews :)

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
