From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cantata: pin to ffmpeg_6; move to by-name; mark darwin as badPlatform
Date: Thu, 07 Nov 2024 00:13:53 +0000
Message-ID: <353982.rc1831882322@nixpkgs.nixlore.dev>
In-Reply-To: <353982.rc1831875011@nixpkgs.nixlore.dev>
References: <353982@nixpkgs.nixlore.dev> <353982.rc1831875011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353982#discussion_r1831882322
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cantata/package.nix b/pkgs/by-name/ca/cantata/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +  meta = {
> +    description = "Graphical client for MPD";
> +    mainProgram = "cantata";
> +    homepage = "https://github.com/cdrummond/cantata";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ peterhoeg ];
> +    # Technically, Cantata should run on Darwin/Windows so if someone wants to
> +    # bother figuring that one out, be my guest.

@khaneliman I will ask ofborg to build it on darwin. If can't build. I will do something like what you said.
