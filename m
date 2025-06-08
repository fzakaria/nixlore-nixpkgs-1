From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csend: init at 0.1.1
Date: Sun, 08 Jun 2025 16:42:40 +0000
Message-ID: <407578.rc2134764970@nixpkgs.nixlore.dev>
In-Reply-To: <407578.patch.071d9f93d150@nixpkgs.nixlore.dev>
References: <407578@nixpkgs.nixlore.dev> <407578.patch.071d9f93d150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407578#discussion_r2134764970
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csend/package.nix b/pkgs/by-name/cs/csend/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    mv build/posix/csend_posix $out/bin
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Peer-to-peer (P2P) chat application designed to run on both modern POSIX-compliant systems";
> +    longDescription = "A peer-to-peer (P2P) chat application designed to run on both modern POSIX-compliant systems (Linux, macOS) and vintage Classic Macintosh computers (System 7.5.3/MacTCP, built with Retro68). Features UDP-based peer discovery and TCP-based text messaging using a simple custom protocol. Includes Docker support for the POSIX version";
> +    homepage = "https://github.com/matthewdeaves/csend";

```suggestion
    homepage = "https://github.com/matthewdeaves/csend";
    changelog = "https://github.com/matthewdeaves/csend/releases/tag/v${finalAttrs.version}"
```
