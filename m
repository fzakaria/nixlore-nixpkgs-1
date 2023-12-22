From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsmasq: Add documentation
Date: Fri, 22 Dec 2023 20:41:00 +0000
Message-ID: <275902.rc1435338235@nixpkgs.nixlore.dev>
In-Reply-To: <275902.patch.da61f0320fc5@nixpkgs.nixlore.dev>
References: <275902@nixpkgs.nixlore.dev> <275902.patch.da61f0320fc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275902#discussion_r1435338235
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsmasq.md b/nixos/modules/services/networking/dnsmasq.md
> @@ -0,0 +1,58 @@
> [...]
> +      log-queries = true;
> +      server = config.networking.nameservers;
> +      # DNSSEC trust anchor. Source: https://data.iana.org/root-anchors/root-anchors.xml
> +      trust-anchor = ".,20326,8,2,E06D44B80B8F1D39A95C0B0D7C65D08458E880409BBC683457104237C7F8EC8D";
> +    };
> +  };
> +}
> +```

```suggestion
\```
## References

- Upstream website: https://dnsmasq.org/
- Manpage: https://dnsmasq.org/docs/dnsmasq-man.html 
- FAQ: https://dnsmasq.org/docs/FAQ
```
