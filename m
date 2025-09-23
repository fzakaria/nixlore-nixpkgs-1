From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Tue, 23 Sep 2025 18:21:47 +0000
Message-ID: <388939.rc2373124188@nixpkgs.nixlore.dev>
In-Reply-To: <388939.patch.0498f12d0010@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.patch.0498f12d0010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2373124188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postal/package.nix b/pkgs/by-name/po/postal/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +      --set GEM_HOME "${rubyEnv}/${rubyEnv.ruby.gemPath}" \
> +      --chdir "$out/share/postal"
> +  '';
> +
> +  passthru.tests.postal = nixosTests.postal;
> +
> +  meta = {
> +    description = "A fully featured open source mail delivery platform for incoming & outgoing e-mail";

```suggestion
    description = "Fully featured open source mail delivery platform for incoming & outgoing e-mail";
```
