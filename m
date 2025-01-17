From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Fri, 17 Jan 2025 08:48:23 +0000
Message-ID: <373563.c2597722862@nixpkgs.nixlore.dev>
In-Reply-To: <373563@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#issuecomment-2597722862
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get 404 for one of the sources: https://codeload.github.com/mlodewijck/pyunormalize/tar.gz/refs/tags/4b45c576567fb0293acb93a308c97cbaba3caa5f
> 
> ```
> error: builder for '/nix/store/89mnhp5bgfv90gix6l9rpb6ppnx5zzs3-source.drv' failed with exit code 1;
>        last 8 log lines:
>        >
>        > trying https://github.com/mlodewijck/pyunormalize/archive/refs/tags/4b45c576567fb0293acb93a308c97cbaba3caa5f.tar.gz
>        >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>        >                                  Dload  Upload   Total   Spent    Left  Speed
>        >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
>        >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
>        > curl: (22) The requested URL returned error: 404
>        > error: cannot download source from any mirror
>        For full logs, run 'nix log /nix/store/89mnhp5bgfv90gix6l9rpb6ppnx5zzs3-source.drv'.
> error: 1 dependencies of derivation '/nix/store/psiv0j6rz2ndcg8wjp2hwqpa8mckn6p6-python3.12-pyunormalize-16.0.0.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/4j1yx8f2wy02lwb03y00y1yqbrkfcdii-python3.12-web3-7.6.1.drv' failed to build
> ```

right. that should be a ref, not tag. I will fix
