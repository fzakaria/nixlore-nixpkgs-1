From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve
Date: Thu, 03 Jul 2025 20:08:33 +0000
Message-ID: <386401.c3033490555@nixpkgs.nixlore.dev>
In-Reply-To: <386401@nixpkgs.nixlore.dev>
References: <386401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386401#issuecomment-3033490555
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea why that would help:
```
$ jj log -r 'ee930f9755f58096ac6e8ca94a1887e0534e2d81::master' --no-graph -T builtin_log_oneline | grep -qF 'davinci-resolve'; echo $?
1
```

Indeed you could try to rerun the build (or on another device/network), as it might've been a fluke
