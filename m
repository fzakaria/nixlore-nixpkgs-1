From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webdriverio: init at 8.32.2
Date: Fri, 23 Feb 2024 21:31:32 +0000
Message-ID: <290867.rc1501187201@nixpkgs.nixlore.dev>
In-Reply-To: <290867.patch.c9894ab176b0@nixpkgs.nixlore.dev>
References: <290867@nixpkgs.nixlore.dev> <290867.patch.c9894ab176b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290867#discussion_r1501187201
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webdriverio/package.nix b/pkgs/by-name/we/webdriverio/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +      ${lib.optionalString withFirefox "--prefix PATH : ${firefox}/bin"} \
> +      ${lib.optionalString withChromium "--prefix PATH : ${chromium}/bin"} \
> +      ${lib.optionalString withGeckodriver "--set GECKODRIVER_FILEPATH ${lib.getExe geckodriver}"} \
> +      ${lib.optionalString withChromedriver "--set CHROMEDRIVER_FILEPATH ${lib.getExe chromedriver}"}
> +  '';
> +
> +  meta = {
> +    description = "Next-gen browser and mobile automation test framework for Node.js.";

```suggestion
    description = "Next-gen browser and mobile automation test framework for Node.js";
```
