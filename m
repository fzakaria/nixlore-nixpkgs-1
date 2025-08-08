From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxwidgets_3_3: init at 3.3.1
Date: Fri, 08 Aug 2025 22:34:12 +0000
Message-ID: <419915.rc2264085267@nixpkgs.nixlore.dev>
In-Reply-To: <419915.patch.896942e50082@nixpkgs.nixlore.dev>
References: <419915@nixpkgs.nixlore.dev> <419915.patch.896942e50082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419915#discussion_r2264085267
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wx/wxwidgets_3_3/package.nix b/pkgs/by-name/wx/wxwidgets_3_3/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    '';
> +    license = licenses.wxWindows;
> +    maintainers = with maintainers; [
> +      tfmoraes
> +      fliegendewurst
> +      wegank
> +    ];
> +    platforms = platforms.unix;

```suggestion
  meta = {
    homepage = "https://www.wxwidgets.org/";
    description = "Cross-Platform C++ GUI Library";
    longDescription = ''
      wxWidgets gives you a single, easy-to-use API for writing GUI applications
      on multiple platforms that still utilize the native platform's controls
      and utilities. Link with the appropriate library for your platform and
      compiler, and your application will adopt the look and feel appropriate to
      that platform. On top of great GUI functionality, wxWidgets gives you:
      online help, network programming, streams, clipboard and drag and drop,
      multithreading, image loading and saving in a variety of popular formats,
      database support, HTML viewing and printing, and much more.
    '';
    license = lib.licenses.wxWindows;
    maintainers = with lib.maintainers; [
      tfmoraes
      fliegendewurst
      wegank
    ];
    platforms = lib.platforms.unix;
```
with lib is outdate
