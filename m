From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Wed, 25 Sep 2024 10:47:12 +0000
Message-ID: <341598.rc1775004428@nixpkgs.nixlore.dev>
In-Reply-To: <341598.patch.bd4a6b9aaec4@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev> <341598.patch.bd4a6b9aaec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#discussion_r1775004428
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crab-hole.md b/nixos/modules/services/networking/crab-hole.md
> @@ -0,0 +1,210 @@
> [...]
> +
> +#### UDP {#module-services-crab-hole-udp}
> +UDP is the simplest downstream, but it is not encrypted.
> +For this you need to use any other protocol.
> +***Note:** This also opens a TCP port*
> +```nix
> +{
> +  services.crab-hole.downstream = [

```suggestion
  services.crab-hole.settings.downstream = [
```
