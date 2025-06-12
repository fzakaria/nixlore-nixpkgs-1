From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] devmode: refactor, modernize
Date: Thu, 12 Jun 2025 15:57:42 +0000
Message-ID: <409766.c2967398000@nixpkgs.nixlore.dev>
In-Reply-To: <409766@nixpkgs.nixlore.dev>
References: <409766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409766#issuecomment-2967398000
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Weird. I am still using `watchexec` to rebuild on change, but for some reason `live-server` doesn't detect the change, although it's supposed to: 
```ShellSession
$ live-server --help
Launch a local network server with live reload feature for static pages
```
