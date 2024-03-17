From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: init at 12.1
Date: Sun, 17 Mar 2024 19:52:11 +0000
Message-ID: <293326.rc1527603042@nixpkgs.nixlore.dev>
In-Reply-To: <293326.patch.a080ce59f0bf@nixpkgs.nixlore.dev>
References: <293326@nixpkgs.nixlore.dev> <293326.patch.a080ce59f0bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293326#discussion_r1527603042
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    changelog = "https://github.com/TechnitiumSoftware/DnsServer/blob/master/CHANGELOG.md";
> +    description = "Authorative and Recursive DNS server for Privacy and Security";
> +    homepage = "https://github.com/TechnitiumSoftware/DnsServer";

```suggestion
    homepage = "https://github.com/TechnitiumSoftware/DnsServer";
    mainProgram = "technitium-dns-server";
```
