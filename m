From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Mon, 23 Jun 2025 23:57:45 +0000
Message-ID: <392710.rc2162707944@nixpkgs.nixlore.dev>
In-Reply-To: <392710.rc2157934542@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev> <392710.rc2157934542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2162707944
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgrx/default.nix b/pkgs/development/tools/rust/cargo-pgrx/default.nix
> @@ -76,4 +76,9 @@ in
>      cargoHash = "sha256-pnMxWWfvr1/AEp8DvG4awig8zjdHizJHoZ5RJA8CL08=";
>    };
>  
> +  cargo-pgrx_0_14_1 = generic {

I had a conversation with one of the maintainers. I tried finding the thread today, but i really dont remember where it is.

The conversation was about when stability will come and the tldr was not in the near future.
