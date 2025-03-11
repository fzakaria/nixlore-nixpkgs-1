From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] waterfox: init at 6.5.6
Date: Tue, 11 Mar 2025 14:28:25 +0000
Message-ID: <388679.rc1989417631@nixpkgs.nixlore.dev>
In-Reply-To: <388679.patch.42a1df4a4f4b@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev> <388679.patch.42a1df4a4f4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679#discussion_r1989417631
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waterfox/package.nix b/pkgs/by-name/wa/waterfox/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +    pref("app.update.enabled", false);
> +    pref("browser.crashReports.unsubmittedCheck.enabled", false);
> +  '';
> +
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "waterfox";
> +  version = version;

```suggestion
  version = "6.5.4";
```
The other `version` is redundant
