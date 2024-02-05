From: "jonboh" <jonboh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn-webview-qt: init at 1.1.2
Date: Mon, 05 Feb 2024 18:40:14 +0000
Message-ID: <283560.rc1478725177@nixpkgs.nixlore.dev>
In-Reply-To: <283560.rc1472954765@nixpkgs.nixlore.dev>
References: <283560@nixpkgs.nixlore.dev> <283560.rc1472954765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283560#discussion_r1478725177
X-GitHub-Login: jonboh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfortivpn-webview-qt/package.nix b/pkgs/by-name/op/openfortivpn-webview-qt/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    mkdir -p $out/bin
> +    cp openfortivpn-webview $out/bin/
> +  '';
> +  meta = with lib; {
> +    description = "Application to perform the SAML single sing-on and easily retrieve the SVPNCOOKIE needed by openfortivpn.";
> +    homepage = "https://github.com/gm-vm/openfortivpn-webview/tree/main";
> +    license = licenses.mit;
> +    maintainers = [ "jonboh" ];

sorry, missed that part and the commit convention on the CONTRIBUITING.md, btw thanks for the review! :)
