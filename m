From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vesktop settings missing in vesktop menu
Date: Fri, 10 May 2024 03:51:25 +0000
Message-ID: <310227.c2103808831@nixpkgs.nixlore.dev>
In-Reply-To: <310227@nixpkgs.nixlore.dev>
References: <310227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310227#issuecomment-2103808831
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah this seems to be a case of https://github.com/Vencord/Vesktop/issues/516. could those affected try disabling the system version of vencord by overriding the package? this can be done with `vesktop.override { withSystemVencord = false; }`
