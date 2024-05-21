From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafanaPlugins.grafana-oncall-app: init at 1.5.1
Date: Tue, 21 May 2024 19:38:35 +0000
Message-ID: <291853.rc1608865467@nixpkgs.nixlore.dev>
In-Reply-To: <291853.patch.254dbdcc6296@nixpkgs.nixlore.dev>
References: <291853@nixpkgs.nixlore.dev> <291853.patch.254dbdcc6296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291853#discussion_r1608865467
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    x86_64-linux = "sha256-8TL8HqiYCUxY2tCItpavYb77rGIpcJBWexwykFNWONg=";
> +    aarch64-linux = "sha256-4rCj+NaKPZbuVohlKmSf1M6m5ng9HZMrwzBCgLPdiok=";
> +    x86_64-darwin = "sha256-bpey6EwwAqXgxjvjJ6ou4rimidHCpUr+Z89YpAZK7z8=";
> +    aarch64-darwin = "sha256-u/U2lu4szf9JFt/zfhGmWKF2OUqpJDNaSI69EDdi1+w=";
> +  };
> +  meta = with lib; {
> +    description =
> +      "Collect and analyze alerts, escalate based on schedules and deliver them to Slack, Phone Calls, SMS and others.";

> `meta.description` must:
> - Be short, just one sentence.
> - [...]
> - Not end with a period (or any punctuation for that matter).

https://github.com/NixOS/nixpkgs/tree/c10fb0df312867b0ae47a580818b317a9ae61f21/pkgs#meta-attributes

How about (taking the beginning of the official GitHub repo description):

```suggestion
    description = "Developer-friendly incident response for Grafana";
```
