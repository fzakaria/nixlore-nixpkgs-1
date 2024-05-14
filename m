From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tickr: init at 0.7.1
Date: Tue, 14 May 2024 09:10:01 +0000
Message-ID: <311602.rc1599668332@nixpkgs.nixlore.dev>
In-Reply-To: <311602.patch.5a2e0c314b6f@nixpkgs.nixlore.dev>
References: <311602@nixpkgs.nixlore.dev> <311602.patch.5a2e0c314b6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311602#discussion_r1599668332
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tickr/package.nix b/pkgs/by-name/ti/tickr/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +        --replace-fail "/usr/share" "$out/share"
> +  '';
> +
> +  meta = {
> +    description = "A GTK-based highly graphically-customizable Feed Ticker";
> +    homepage = "http://www.open-tickr.net";
> +    changelog = "https://www.open-tickr.net/history.php";
> +    license = lib.licenses.gpl3;

>  *	TICKR - GTK-based Feed Reader - Copyright (C) Emmanuel Thomas-Maurin 2009-2021
> *	<manutm007@gmail.com>
> *
> * 	This program is free software: you can redistribute it and/or modify
> * 	it under the terms of the GNU General Public License as published by
> * 	the Free Software Foundation, either version 3 of the License, or
> * 	(at your option) any later version.
```suggestion
    license = lib.licenses.gpl3Plus;
```
