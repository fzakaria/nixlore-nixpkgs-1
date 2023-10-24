From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] net-news-wire: init at 6.1.4
Date: Tue, 24 Oct 2023 15:20:20 +0000
Message-ID: <262904.rc1370389426@nixpkgs.nixlore.dev>
In-Reply-To: <262904@nixpkgs.nixlore.dev>
References: <262904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262904#discussion_r1370389426
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/net-news-wire/default.nix b/pkgs/applications/networking/feedreaders/net-news-wire/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "RSS reader for macOS and iOS";
> +    longDescription = ''
> +      It’s like podcasts — but for reading.
> +      NetNewsWire shows you articles from your favorite blogs and news sites and keeps track of what you’ve read.

This is probably not a big deal, but just for the sake of being safe, maybe we should swap out these ticks with more ASCII-compliant ones?

```suggestion
      It's like podcasts — but for reading.
      NetNewsWire shows you articles from your favorite blogs and news sites and keeps track of what you've read.
```
