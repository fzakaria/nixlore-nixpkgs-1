From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptabase: init at 1.35.3
Date: Wed, 24 Jul 2024 18:13:55 +0000
Message-ID: <313918.c2248632639@nixpkgs.nixlore.dev>
In-Reply-To: <313918@nixpkgs.nixlore.dev>
References: <313918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313918#issuecomment-2248632639
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ┃        > trying https://github.com/heptameta/project-meta/releases/download/v1.32.16/Heptabase-1.32.16.AppImage
> ┃        >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
> ┃        >                                  Dload  Upload   Total   Spent    Left  Speed
> ┃        >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> ┃        > curl: (22) The requested URL returned error: 404
> ┃        > error: cannot download Heptabase-1.32.16.AppImage from any mirror
> ```

Apparently the changed something in the meantime. I've bumped the derivation to use the latest version available
