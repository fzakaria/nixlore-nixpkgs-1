From: "junekept" <junekept@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vesktop settings missing in vesktop menu
Date: Fri, 10 May 2024 16:16:08 +0000
Message-ID: <310227.c2104877753@nixpkgs.nixlore.dev>
In-Reply-To: <310227@nixpkgs.nixlore.dev>
References: <310227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310227#issuecomment-2104877753
X-GitHub-Login: junekept
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I sadly can't reproduce this. Can one of you check the JavaScript console by pressing Ctrl + Shift + I

There's a lot of errors in the log (mostly about stack size and reflection stuff) from Vencord, but I do specifically notice this:
`Patch by Settings had no effect (Module id is 202022): /\{section:([A-Za-z_$][\w$]*\.[A-Za-z_$][\w$]*)\.HEADER,\s*label:([A-Za-z_$][\w$]*)\.[A-Za-z_$][\w$]*\.Messages\.ACTIVITY_SETTINGS\}/
`
