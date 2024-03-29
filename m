From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fido2luks: move to by-name & fix build
Date: Fri, 29 Mar 2024 15:18:22 +0000
Message-ID: <297238.rc1544613717@nixpkgs.nixlore.dev>
In-Reply-To: <297238.rc1536657500@nixpkgs.nixlore.dev>
References: <297238@nixpkgs.nixlore.dev> <297238.rc1536657500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297238#discussion_r1544613717
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fido2luks/Cargo.toml b/pkgs/by-name/fi/fido2luks/Cargo.toml
> @@ -14,7 +14,7 @@ categories = ["command-line-utilities"]
>  license = "MPL-2.0"
>  
>  [dependencies]
> -ctap_hmac = { version="0.4.5", features = ["request_multiple"] }
> +ctap_hmac = { git="https://github.com/robin-nitrokey/ctap", rev="29f684c88b6247b3fabaaa8bb75da45d48a92c69", features = ["request_multiple"] }

done
i also removed the nitrokey fix, since it didn't work anyway
