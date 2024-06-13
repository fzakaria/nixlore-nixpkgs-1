From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codecrafters-cli: init at 29
Date: Thu, 13 Jun 2024 18:35:43 +0000
Message-ID: <318847.rc1638718661@nixpkgs.nixlore.dev>
In-Reply-To: <318847.patch.fc2c161fe68e@nixpkgs.nixlore.dev>
References: <318847@nixpkgs.nixlore.dev> <318847.patch.fc2c161fe68e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318847#discussion_r1638718661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codecrafters-cli/package.nix b/pkgs/by-name/co/codecrafters-cli/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-h8W9MHKnJCktVn8ZL3agSD7PcihF3Ow/KEElSIPUPlM=";
> +  };
> +  vendorHash = "sha256-TQcxzfiqKeCQZUKLHnPjBa/0WsYJhER3fmr4cRGFknw=";
> +
> +  nativeBuildInputs = [git];
> +
> +  meta = with lib; {
> +    inherit (src.meta) homepage;

Please write out the homepage, so that reviewers can easily click on it
