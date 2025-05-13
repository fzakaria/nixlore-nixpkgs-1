From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 13 May 2025 11:53:49 +0000
Message-ID: <406725.rc2086638567@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2086496483@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2086496483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2086638567
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +    servicePath=$out/lib/systemd/system/nordvpnd.service
> +
> +    # can have at most one ExecStart, use Exec instead which can be overriden
> +    substituteInPlace $servicePath --replace-fail ExecStart Exec
> +  '';
> +
> +  meta = with lib; {

I've seen both in nixpkgs but ok
