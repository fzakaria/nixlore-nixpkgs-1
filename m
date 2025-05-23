From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdt-client: init at 2.0.112
Date: Fri, 23 May 2025 16:07:17 +0000
Message-ID: <409140.rc2104916761@nixpkgs.nixlore.dev>
In-Reply-To: <409140.patch.ddd3554d074e@nixpkgs.nixlore.dev>
References: <409140@nixpkgs.nixlore.dev> <409140.patch.ddd3554d074e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409140#discussion_r2104916761
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdt-client/allow-easier-config.diff b/pkgs/by-name/rd/rdt-client/allow-easier-config.diff
> @@ -0,0 +1,21 @@
> [...]
> + builder.Configuration.Bind(appSettings);
> +@@ -200,4 +203,4 @@ catch (Exception ex)
> + finally
> + {
> +     Log.CloseAndFlush();
> +-}
> +\ No newline at end of file
> ++}

The second hunk of that patch only changes the newline at the end of the file. Not required, let's get rid of it.
