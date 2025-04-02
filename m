From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana-agent: remove
Date: Wed, 02 Apr 2025 16:07:11 +0000
Message-ID: <395514.rc2025165359@nixpkgs.nixlore.dev>
In-Reply-To: <395514.patch.28b1639d5790@nixpkgs.nixlore.dev>
References: <395514@nixpkgs.nixlore.dev> <395514.patch.28b1639d5790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395514#discussion_r2025165359
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -747,6 +747,7 @@ mapAliases {
>    gobby5 = throw "'gobby5' has been renamed to/replaced by 'gobby'"; # Converted to throw 2024-10-17
>    gradle_6 = throw "Gradle 6 has been removed, as it is end-of-life (https://endoflife.date/gradle) and has many vulnerabilities that are not resolved until Gradle 7."; # Added 2024-10-30
>    gradle_6-unwrapped = throw "Gradle 6 has been removed, as it is end-of-life (https://endoflife.date/gradle) and has many vulnerabilities that are not resolved until Gradle 7."; # Added 2024-10-30
> +  grafana-agent = throw "Grafana Agent has been removed, as it only works with an EOL compiler and will become EOL during the 25.05 release"; # Added 2025-04-02

```suggestion
  grafana-agent = throw "'grafana-agent' has been removed, as it only works with an EOL compiler and will become EOL during the 25.05 release. Consider migrating to 'grafana-alloy' instead"; # Added 2025-04-02
```
