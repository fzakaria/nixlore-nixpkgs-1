From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hb-honeypot: init at 0-unstable-2024-02-13
Date: Thu, 25 Apr 2024 06:10:57 +0000
Message-ID: <288674.rc1578920648@nixpkgs.nixlore.dev>
In-Reply-To: <288674.patch.e4a57fcbe0d0@nixpkgs.nixlore.dev>
References: <288674@nixpkgs.nixlore.dev> <288674.patch.e4a57fcbe0d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288674#discussion_r1578920648
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hb/hb-honeypot/package.nix b/pkgs/by-name/hb/hb-honeypot/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Script that listens on TCP port 443 and responds with completely bogus SSL heartbeat responses, unless it detects the start of a byte pattern similar to that used in Jared Stafford's";
> +    mainProgram = "hb-honeypot";
> +    homepage = "https://github.com/D3vil0p3r/hb-honeypot";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.unix;
> +    license = licenses.gpl3Plus;

`LICENSE` file corresponds to `gpl3Only`. Given this is your project would you please clarify?
