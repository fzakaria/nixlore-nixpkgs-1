From: "Arne-Zillhardt" <Arne-Zillhardt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CalCLI: init at 0.0.6
Date: Tue, 27 May 2025 03:09:08 +0000
Message-ID: <411196.rc2108070674@nixpkgs.nixlore.dev>
In-Reply-To: <411196.rc2107787720@nixpkgs.nixlore.dev>
References: <411196@nixpkgs.nixlore.dev> <411196.rc2107787720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411196#discussion_r2108070674
X-GitHub-Login: Arne-Zillhardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calcli/package.nix b/pkgs/by-name/ca/calcli/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = {
> +    description = "An overengineered (because it's fun) cross-platform CLI calculator app with a rich set of features";
> +    homepage = "https://github.com/n0rdy/calcli";
> +    license = lib.licenses.agpl3Only;
> +    mainProgram = "calcli";
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with lib.maintainers; [
> +      Arne-Zillhardt

Thanks, should be changed now. Also saw there was a typo in my name in the `maintainer-list.nix` (Writing your own name is hard =) Should also be changed now)
