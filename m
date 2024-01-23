From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gprename: init at 20230429
Date: Tue, 23 Jan 2024 15:24:51 +0000
Message-ID: <277935.c1906283133@nixpkgs.nixlore.dev>
In-Reply-To: <277935@nixpkgs.nixlore.dev>
References: <277935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277935#issuecomment-1906283133
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should now be fixed
seem like sourceforge mirror paths are different from the web paths
luckily, they are quite straightforward:
`https://examplemirror.sourceforge.net/sourceforge/<projectname>/<filename>`

in nixpkgs case fetchurl turns
`mirror://sourceforge/<projectname>/<filename>` into the different mirror paths
