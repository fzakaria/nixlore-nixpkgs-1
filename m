From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abracadabra: 2.2.4 -> 2.3.1
Date: Wed, 06 Dec 2023 09:34:36 +0000
Message-ID: <272351.rc1416996907@nixpkgs.nixlore.dev>
In-Reply-To: <272351.rc1416292460@nixpkgs.nixlore.dev>
References: <272351@nixpkgs.nixlore.dev> <272351.rc1416292460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272351#discussion_r1416996907
X-GitHub-Login: markuskowa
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

`grep -R 'sha256 = "sha256-' pkgs  | wc -l` yields 7356 results. My point is that it simply should be done with one big search-and-replace at some point.
