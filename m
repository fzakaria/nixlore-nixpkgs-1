From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.mkEUI64Suffix: init
Date: Tue, 09 Sep 2025 17:49:32 +0000
Message-ID: <416086.rc2334351450@nixpkgs.nixlore.dev>
In-Reply-To: <416086.rc2333262969@nixpkgs.nixlore.dev>
References: <416086@nixpkgs.nixlore.dev> <416086.rc2333262969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416086#discussion_r2334351450
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -45,5 +53,49 @@ in
> [...]
> +      ```
> +      mkEUI64Suffix :: String -> String
> +      ```
> +
> +      # Argumemts
> +
> +      mac
> +      : The MAC address (may contain these delimiters: `:`, `-` or `.` but it's not necessary)

Well, it's ok to keep them. I just think it's strange: literally no option in NixOS uses these others formats
