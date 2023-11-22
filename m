From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: support cross compilation
Date: Wed, 22 Nov 2023 21:44:48 +0000
Message-ID: <269169.c1823549127@nixpkgs.nixlore.dev>
In-Reply-To: <269169@nixpkgs.nixlore.dev>
References: <269169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269169#issuecomment-1823549127
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe that fix isn't required anymore and this could also be fixed by removing the statement:
> 
> ```
> --replace "INTROSPECTION_SCANNER_ENV" "# DISABLED"
> ```

yep, this works too. applied ✅
