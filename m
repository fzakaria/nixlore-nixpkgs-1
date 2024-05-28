From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: fix evaluation failure when `fonts.packages` contains path
Date: Tue, 28 May 2024 02:32:43 +0000
Message-ID: <315149.c2134250947@nixpkgs.nixlore.dev>
In-Reply-To: <315149@nixpkgs.nixlore.dev>
References: <315149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315149#issuecomment-2134250947
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Better fixes than my last proposal are to filter out non-package elements of fonts.packages or wrap them in packages. I think the former is good enough to be a default value and keeps the module simple.

done
