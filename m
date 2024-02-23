From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wastebin: init at 2.4.3
Date: Fri, 23 Feb 2024 20:28:59 +0000
Message-ID: <287455.rc1501136085@nixpkgs.nixlore.dev>
In-Reply-To: <287455.rc1500842012@nixpkgs.nixlore.dev>
References: <287455@nixpkgs.nixlore.dev> <287455.rc1500842012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287455#discussion_r1501136085
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wastebin/package.nix b/pkgs/by-name/wa/wastebin/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "Wastebin is a pastebin";
> +    homepage = "https://github.com/matze/wastebin";
> +    changelog = "https://github.com/matze/wastebin/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ pinpox ];

done
