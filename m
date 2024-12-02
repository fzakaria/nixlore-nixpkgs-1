From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenoh: initial add 1.0.3
Date: Mon, 02 Dec 2024 20:17:03 +0000
Message-ID: <361087.rc1866553891@nixpkgs.nixlore.dev>
In-Reply-To: <361087.patch.9486e836ccf7@nixpkgs.nixlore.dev>
References: <361087@nixpkgs.nixlore.dev> <361087.patch.9486e836ccf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361087#discussion_r1866553891
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenoh/package.nix b/pkgs/by-name/ze/zenoh/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +    passthru.tests.version = testers.testVersion {
> +      package = self;
> +      version = "v" + version;
> +    };
> +
> +    meta = {
> +      description = "Zenoh unifies data in motion, data in-use, data at rest and computations. It carefully blends traditional pub/sub with geo-distributed storages, queries and computations, while retaining a level of time and space efficiency that is well beyond any of the mainstream stacks";

```suggestion
      description = "Communication protocol that combines pub/sub with key value storage and computation";
      longDescription = ''
        Zenoh is a high-performance protocol for data in motion and at rest. It combines pub/sub, geo-distributed storage, queries, and computations into a single, efficient framework. Zenoh excels at low-latency data exchange and distributed data management, making it ideal for applications requiring high performance and scalability.
      ''; 
```
