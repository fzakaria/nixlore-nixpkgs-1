From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.mitmproxy: init
Date: Fri, 04 Jul 2025 08:31:51 +0000
Message-ID: <421815.rc2184732953@nixpkgs.nixlore.dev>
In-Reply-To: <421815.patch.bdd3e4f38ac1@nixpkgs.nixlore.dev>
References: <421815@nixpkgs.nixlore.dev> <421815.patch.bdd3e4f38ac1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421815#discussion_r2184732953
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mitmproxy.nix b/nixos/tests/mitmproxy.nix
> @@ -0,0 +1,129 @@
> [...]
> +
> +      t.assertEqual("success", curl("http://localhost:8000/old", True))
> +
> +      machine.send_key("ctrl-c")
> +
> +      # replay
> +
> +      curl("http://localhost:8000/reset", False)

Where does `/reset` come from?
