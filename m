From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dronecan-gui-tool: init at 1.2.28-unstable-2025-06-17
Date: Mon, 11 Nov 2024 07:18:33 +0000
Message-ID: <310975.rc1836058050@nixpkgs.nixlore.dev>
In-Reply-To: <310975.patch.4a233ffae53c@nixpkgs.nixlore.dev>
References: <310975@nixpkgs.nixlore.dev> <310975.patch.4a233ffae53c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310975#discussion_r1836058050
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/easywebdav/default.nix b/pkgs/development/python-modules/easywebdav/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  dependencies = [ requests ];
> +
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "easywebdav" ];
> +
> +  meta = {
> +    description = "A straight-forward WebDAV client, implemented using Requests";

```suggestion
    description = "Straight-forward WebDAV client, implemented using Requests";
```
