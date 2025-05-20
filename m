From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] heimdall: Bring back the other platforms
Date: Tue, 20 May 2025 10:39:37 +0000
Message-ID: <407464.rc2097628949@nixpkgs.nixlore.dev>
In-Reply-To: <407464.patch.6a293f6a8128@nixpkgs.nixlore.dev>
References: <407464@nixpkgs.nixlore.dev> <407464.patch.6a293f6a8128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407464#discussion_r2097628949
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heimdall/package.nix b/pkgs/by-name/he/heimdall/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    '';
> +
> +  meta = with lib; {
> +    homepage = "https://git.sr.ht/~grimler/Heimdall";
> +    description = "Cross-platform tool suite to flash firmware onto Samsung Galaxy devices";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [
> +      peterhoeg

And then just drop me as well please.
