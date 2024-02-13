From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Tue, 13 Feb 2024 14:40:28 +0000
Message-ID: <287236.rc1487980495@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1487942842@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1487942842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1487980495
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.md b/nixos/modules/services/networking/netbird.md
> @@ -2,55 +2,113 @@
> [...]
> +      allowedTCPPorts = [ 8080 ];
> +    };
> +  };
> +}
>  ```
>  
> -The address will by default be `unix:///var/run/netbird-<name>`.
> +## Configuration interpolation {#module-services-netbird-interpolation}

yeah, I'm not sure what to call it either, how about *Configuration overview*?
