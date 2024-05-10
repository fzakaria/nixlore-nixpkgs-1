From: "sylvi-3" <sylvi-3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vesktop settings missing in vesktop menu
Date: Fri, 10 May 2024 17:29:55 +0000
Message-ID: <310227.c2105000162@nixpkgs.nixlore.dev>
In-Reply-To: <310227@nixpkgs.nixlore.dev>
References: <310227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310227#issuecomment-2105000162
X-GitHub-Login: sylvi-3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (vesktop.override { withSystemVencord = false; })

I did this and it seems to have fixed the issue, the Vencord header in the settings is there now. I haven't tried out the plugins yet, but I didn't even notice when this issue originally developed, because there was no change in my plugin functions. Thank you so much !!
