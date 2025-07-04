From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lgtv-ip-control: init at 4.3.0
Date: Fri, 04 Jul 2025 01:55:21 +0000
Message-ID: <421943.rc2184126345@nixpkgs.nixlore.dev>
In-Reply-To: <421943.rc2182854566@nixpkgs.nixlore.dev>
References: <421943@nixpkgs.nixlore.dev> <421943.rc2182854566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421943#discussion_r2184126345
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lg/lgtv-ip-control/package.nix b/pkgs/by-name/lg/lgtv-ip-control/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    install -Dm755 bin/lgtv-ip-control.cjs $out/bin/lgtv-ip-control
> +    cp -r dist $out/dist
> +    cp -r node_modules $out/node_modules
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    changelog = "https://github.com/WesSouza/lgtv-ip-control/blob/${finalAttrs.src.tag}/CHANGELOG.md";

All good, I should've double checked as well
