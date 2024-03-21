From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv-osc-modern, modernx, modernx-zydezu: init
Date: Thu, 21 Mar 2024 20:31:05 +0000
Message-ID: <296835.c2013673416@nixpkgs.nixlore.dev>
In-Reply-To: <296835@nixpkgs.nixlore.dev>
References: <296835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296835#issuecomment-2013673416
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK diff looks good. Commit messages should prefixed with `mpvScripts.`, example:

```
mpvScripts.mpv-osc-moder: init at ...
```

This way ofborg would also build those automatically.
