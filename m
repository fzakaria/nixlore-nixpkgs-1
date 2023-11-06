From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitmproxy: 9.0.1 -> 10.1.1
Date: Mon, 06 Nov 2023 12:10:37 +0000
Message-ID: <264207.rc1383235868@nixpkgs.nixlore.dev>
In-Reply-To: <264207.patch.2540af169e2e@nixpkgs.nixlore.dev>
References: <264207@nixpkgs.nixlore.dev> <264207.patch.2540af169e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264207#discussion_r1383235868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy-rs/default.nix b/pkgs/development/python-modules/mitmproxy-rs/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "The Rust bits in mitmproxy";
> +    homepage = " https://github.com/mitmproxy/mitmproxy_rs";
> +    changelog = "https://github.com/mitmproxy/mitmproxy_rs/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ fab ];
> +    platforms = platforms.all;

We default to unix here by buildPythonPackage which is more correct than all
