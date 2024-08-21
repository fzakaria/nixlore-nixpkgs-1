From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Wed, 21 Aug 2024 01:23:45 +0000
Message-ID: <336137.rc1724161112@nixpkgs.nixlore.dev>
In-Reply-To: <336137.rc1723856033@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev> <336137.rc1723856033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1724161112
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -559,6 +657,7 @@ def run(
>          parser = self.create_parser()
>          args = parser.parse_args()
>          command = args.command or "update"
> +        logging.basicConfig()

Logging at info level is a good idea.
