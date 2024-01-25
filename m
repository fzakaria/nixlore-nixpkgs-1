From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: licenses: composite licenses
Date: Thu, 25 Jan 2024 10:42:10 +0000
Message-ID: <283706.c1909887511@nixpkgs.nixlore.dev>
In-Reply-To: <283706@nixpkgs.nixlore.dev>
References: <283706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283706#issuecomment-1909887511
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I guess dual in general is what GPL calls «at the  option of the user». Pessimistic reminds me the «portions copyright» notices. 

If things are truly composable, the partial example you give is «portions licensed» [ («at the option of user» [‘old license’, ‘new license’]) ‘new license’].

If upstream has enough control over the project, it might distribute things under incompatible licenses by the way. It might even make sense, as in «this combo of portion licenses is how you can make use of the whole package, but if you need to copy just a couple of functions, you can have them under another license not compatible with the entire project».

And «at the option of user» lets Hydra operators as the intermediate users to «downcast» and receive the specified portion of the package under only one of the options provided before redistributing, so the complexity can usually be kept in check if things get too long.
