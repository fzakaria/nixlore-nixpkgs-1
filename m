From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.46.1 -> 1.47.0
Date: Wed, 28 Aug 2024 20:59:18 +0000
Message-ID: <336919.c2316242004@nixpkgs.nixlore.dev>
In-Reply-To: <336919@nixpkgs.nixlore.dev>
References: <336919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336919#issuecomment-2316242004
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error build with enable log management:
```
rror: builder for '/nix/store/sn2qkrkn89d8s1vsq38jimyjjcs66gbs-netdata-1.47.0.drv' failed with exit code 1;
       last 10 log lines:
       > -- Installing: /nix/store/q37kqdfsyi5wxdc5nq0860wn376fqdb9-netdata-1.47.0/share/netdata/web/registry-hello.html
       > -- Installing: /nix/store/q37kqdfsyi5wxdc5nq0860wn376fqdb9-netdata-1.47.0/share/netdata/web/switch.html
       > -- Installing: /nix/store/q37kqdfsyi5wxdc5nq0860wn376fqdb9-netdata-1.47.0/share/netdata/web/ilove.html
       > -- Installing: /nix/store/q37kqdfsyi5wxdc5nq0860wn376fqdb9-netdata-1.47.0/share/netdata/web/old/index.html
       > -- Installing: /nix/store/q37kqdfsyi5wxdc5nq0860wn376fqdb9-netdata-1.47.0/share/netdata/web/static/img/netdata-logomark.svg
       > -- Installing: /nix/store/q37kqdfsyi5wxdc5nq0860wn376fqdb9-netdata-1.47.0/share/netdata/web/css/morris-0.5.1.css
       > -- Installing: /nix/store/q37kqdfsyi5wxdc5nq0860wn376fqdb9-netdata-1.47.0/share/netdata/web/css/c3-0.4.18.min.css
       > -- Installing: /nix/store/q37kqdfsyi5wxdc5nq0860wn376fqdb9-netdata-1.47.0/share/netdata/web/.well-known/dnt/cookies
       > -- Installing: /nix/store/q37kqdfsyi5wxdc5nq0860wn376fqdb9-netdata-1.47.0/share/netdata/web/v0/index.html
       > mv: cannot stat '/nix/store/q37kqdfsyi5wxdc5nq0860wn376fqdb9-netdata-1.47.0/libexec/netdata/plugins.d/logs-management.plugin': No such file or directory
       For full logs, run 'nix log /nix/store/sn2qkrkn89d8s1vsq38jimyjjcs66gbs-netdata-1.47.0.drv'.

```
