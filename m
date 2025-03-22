From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Sat, 22 Mar 2025 16:28:27 +0000
Message-ID: <388939.rc2008808624@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2007462750@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2007462750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2008808624
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.md b/nixos/modules/services/mail/postal.md
> @@ -0,0 +1,112 @@
> [...]
> +a credential for Postal itself, put the credential key in your
> +`SMTP_PASSWORD` environment variable, and ensure your
> +[`services.postal.settings.smtp`](#opt-services.postal.settings) are correct.
> +
> +You can now test sending mail from the CLI:
> +
> +```sh
> +su postal -c "postal test-app-smtp you@example.com"

I applied "sudo -u" in the wrapper and updated the doc accordingly
