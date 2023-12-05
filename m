From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abracadabra: 2.2.4 -> 2.3.1
Date: Tue, 05 Dec 2023 21:43:36 +0000
Message-ID: <272351.rc1416312274@nixpkgs.nixlore.dev>
In-Reply-To: <272351.rc1416292460@nixpkgs.nixlore.dev>
References: <272351@nixpkgs.nixlore.dev> <272351.rc1416292460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272351#discussion_r1416312274
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/abracadabra/default.nix b/pkgs/applications/radio/abracadabra/default.nix
> @@ -6,13 +6,13 @@
> [...]
> +  version = "2.3.1";
>  
>    src = fetchFromGitHub {
>      owner = "KejPi";
>      repo = "AbracaDABra";
>      rev = "v${version}";
> -    sha256 = "sha256-gpZ6ckV//fhDlpAqmMwL4XNXX7xFmGi58fkOC4oRcDM=";
> +    sha256 = "sha256-HRwgtNCrEzo6uXNJHG3PwpBAXVTppYUTmiwKWi3reho=";

I am not aware of tree-wide initiative for this, right now, it seems to be incremental each time a line that contains sha256 is updated.
