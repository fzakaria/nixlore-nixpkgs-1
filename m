From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wordfence-cli: init at 5.0.1
Date: Mon, 02 Jun 2025 18:27:18 +0000
Message-ID: <409458.rc2121871314@nixpkgs.nixlore.dev>
In-Reply-To: <409458.patch.662e4e10b412@nixpkgs.nixlore.dev>
References: <409458@nixpkgs.nixlore.dev> <409458.patch.662e4e10b412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409458#discussion_r2121871314
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1338,6 +1338,11 @@
>      name = "alyaeanyx";
>      keys = [ { fingerprint = "1F73 8879 5E5A 3DFC E2B3 FA32 87D1 AADC D25B 8DEE"; } ];
>    };
> +  am-on = {
> +    name = "Amon Stopinšek";
> +    github = "am-on";
> +    githubId = 8530224;
> +  };

This needs to be in its own commit titled `maintainers: add am-on` and be the first commit before any other changes.
