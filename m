From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scipy: remove references to dev outputs
Date: Sun, 24 Mar 2024 21:24:54 +0000
Message-ID: <298685.c2016948143@nixpkgs.nixlore.dev>
In-Reply-To: <298685@nixpkgs.nixlore.dev>
References: <298685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298685#issuecomment-2016948143
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the difference between that and `remove-references-to`?

On 24 March 2024 23:06:56 GMT+02:00, Sandro ***@***.***> wrote:
>nuke-reference replaces the paths in the file referencing the build time dependencies with fake nix store paths only containing eeeeees.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/298685#issuecomment-2016943189
>You are receiving this because your review was requested.
>
>Message ID: ***@***.***>
