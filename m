From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-slack: init at a9ba2f9249bdc5df69a1349122d1769e7e48c9e1
Date: Tue, 19 Mar 2024 17:23:04 +0000
Message-ID: <297221.rc1530795933@nixpkgs.nixlore.dev>
In-Reply-To: <297221.rc1530757373@nixpkgs.nixlore.dev>
References: <297221@nixpkgs.nixlore.dev> <297221.rc1530757373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297221#discussion_r1530795933
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-slack/package.nix b/pkgs/by-name/ma/mautrix-slack/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  # There are no tests in mautrix-slack.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/mautrix/slack";
> +    description = " A Matrix-Slack puppeting bridge";
> +    license = licenses.agpl3Plus;
> +    maintainers = teams.matrix.members;

I think this sets false expectations on how many maintainers there actually are (I for example don't even use Slack for work these days, so I don't expect to need it anytime soon).
