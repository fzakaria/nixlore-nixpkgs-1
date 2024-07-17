From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: init at 2.0.7
Date: Wed, 17 Jul 2024 14:59:02 +0000
Message-ID: <311927.rc1681213592@nixpkgs.nixlore.dev>
In-Reply-To: <311927.patch.241fe521475c@nixpkgs.nixlore.dev>
References: <311927@nixpkgs.nixlore.dev> <311927.patch.241fe521475c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311927#discussion_r1681213592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
> @@ -0,0 +1,219 @@
> [...]
> +from typing import Dict, Final, List, Optional, Set, Union, cast
> +from urllib.request import urlopen
> +
> +from jinja2 import Environment
> +from packaging.requirements import Requirement
> +
> +TEMPLATE = """
> +# Do not edit manually, run ./update-providers.py

```suggestion
TEMPLATE = """# Do not edit manually, run ./update-providers.py
```
