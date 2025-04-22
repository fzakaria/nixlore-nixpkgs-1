From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-atlas-cli: init at 1.42.0
Date: Tue, 22 Apr 2025 20:14:03 +0000
Message-ID: <398530.rc2054787772@nixpkgs.nixlore.dev>
In-Reply-To: <398530.patch.a09871dc9835@nixpkgs.nixlore.dev>
References: <398530@nixpkgs.nixlore.dev> <398530.patch.a09871dc9835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398530#discussion_r2054787772
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mongodb-atlas-cli/package.nix b/pkgs/by-name/mo/mongodb-atlas-cli/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      package = mongodb-atlas-cli;
> +      version = "v${version}";
> +    };
> +  };
> +
> +  meta = {
> +    homepage = "https://www.mongodb.com/try/download/shell";
> +    description = "The MongoDB Atlas CLI is a modern command line interface that enables you to manage MongoDB Atlas from the terminal.";

We don't end this with punctuation and don't start with 'The'. See [meta.description](https://nixos.org/manual/nixpkgs/stable/#var-meta-description) and try to adhere to that.
