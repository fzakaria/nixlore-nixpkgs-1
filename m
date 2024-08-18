From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frr: refactor
Date: Sun, 18 Aug 2024 12:18:32 +0000
Message-ID: <327099.rc1720964124@nixpkgs.nixlore.dev>
In-Reply-To: <327099.patch.ecdfb14ef92a@nixpkgs.nixlore.dev>
References: <327099@nixpkgs.nixlore.dev> <327099.patch.ecdfb14ef92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327099#discussion_r1720964124
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -85,7 +85,7 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [filebeat](https://www.elastic.co/guide/en/beats/filebeat/current/filebeat-overview.html), a lightweight shipper for forwarding and centralizing log data. Available as [services.filebeat](#opt-services.filebeat.enable).
>  
> -- [FRRouting](https://frrouting.org/), a popular suite of Internet routing protocol daemons (BGP, BFD, OSPF, IS-IS, VRRP and others). Available as [services.frr](#opt-services.frr.babel.enable).
> +- [FRRouting](https://frrouting.org/), a popular suite of Internet routing protocol daemons (BGP, BFD, OSPF, IS-IS, VRRP and others). Available as [services.frr](#opt-services.frr.babeld.enable).

This won't be backported to a EOL release 22.05, so let's drop this change.
