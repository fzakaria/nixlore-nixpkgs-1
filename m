From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Thu, 02 Nov 2023 19:25:54 +0000
Message-ID: <265056.rc1380677708@nixpkgs.nixlore.dev>
In-Reply-To: <265056.patch.28614f6861af@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev> <265056.patch.28614f6861af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#discussion_r1380677708
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mouse-actions/package.nix b/pkgs/by-name/mo/mouse-actions/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jersou";
> +    repo = "mouse-actions";
> +    rev = "v${version}";
> +    hash = "sha256-02E4HrKIoBV3qZPVH6Tjz9Bv/mh5C8amO1Ilmd+YO5g=";
> +  };
> +
> +  cargoHash = "sha256-GRClGC6+3J/YW5jVh7iAb2idD6/PycG854XbBIkfB/c=";

```suggestion
  cargoHash = "sha256-5SUVZlrXIPtlu9KBzucZDCp5t5t8Z4/Nfht2Pw5agVI=";
```
