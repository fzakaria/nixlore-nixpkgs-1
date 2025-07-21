From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-mobile: update and refactor
Date: Mon, 21 Jul 2025 01:50:57 +0000
Message-ID: <418920.c3095017914@nixpkgs.nixlore.dev>
In-Reply-To: <418920@nixpkgs.nixlore.dev>
References: <418920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418920#issuecomment-3095017914
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Pablo1107 could you verify that this actually builds for you in the current state?
> 
> ```
> building '/nix/store/ni8ymxblmgd3lvkbpj05hh792rlibdys-source.drv'...
> 
> trying https://gitlab.com/api/v4/projects/postmarketOS%2Fmobile-config-firefox/repository/archive.tar.gz?sha=4.6.0
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> curl: (22) The requested URL returned error: 404
> Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> curl: (22) The requested URL returned error: 404
> Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
> Warning: left.
>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> curl: (22) The requested URL returned error: 404
> Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> curl: (22) The requested URL returned error: 404
> error: cannot download source from any mirror
> ```
> 
> I'm seeing that the 4.6.0 tag is online in https://gitlab.postmarketos.org/postmarketOS/mobile-config-firefox/-/tags, but not in the old repo, we still seem to be referencing https://gitlab.com/postmarketOS/mobile-config-firefox/-/tags

Sorry about that, I did those last commit on a hurry. I'm using an overlay to build it on a OnePlus 6 and it build.
