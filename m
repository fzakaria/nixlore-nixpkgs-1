From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: init at 1.13.2
Date: Tue, 06 Aug 2024 16:13:00 +0000
Message-ID: <332501.rc1705802583@nixpkgs.nixlore.dev>
In-Reply-To: <332501.rc1704977810@nixpkgs.nixlore.dev>
References: <332501@nixpkgs.nixlore.dev> <332501.rc1704977810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332501#discussion_r1705802583
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/update.sh b/pkgs/by-name/sy/sysdig-cli-scanner/update.sh
> @@ -0,0 +1,51 @@
> [...]
> +  local url="$3"
> +  local hash="$4"
> +  cat >> "$VERSIONS_FILE" << EOF
> +
> +[${architecture}-${operating_system}]
> +url="$url"
> +hash="$hash"
> +EOF

If you think that's interesting, alright, but I currently have no good reason for recommending this. Maybe other nixpkgs folks can chime in on this…
