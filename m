From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: add fhs passthru
Date: Fri, 06 Sep 2024 10:57:41 +0000
Message-ID: <339852.c2333803820@nixpkgs.nixlore.dev>
In-Reply-To: <339852@nixpkgs.nixlore.dev>
References: <339852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339852#issuecomment-2333803820
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to be sure, has anyone actually tested the feature locally ?

I've tested it with the Zed Python extension, which doesn't work without the FHS but works with it. I'd be happy the hear about other extensions to know if we have to add more packages than glibc.
