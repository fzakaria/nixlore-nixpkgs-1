From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/glance: glance-start-pre: install: invalid user 'glance'
Date: Wed, 15 Oct 2025 10:38:36 +0000
Message-ID: <409348.c3405780405@nixpkgs.nixlore.dev>
In-Reply-To: <409348@nixpkgs.nixlore.dev>
References: <409348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409348#issuecomment-3405780405
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still reproducible on nixos-unstable (cf3f5c4)
```
жов 15 13:25:26 akane systemd[1]: Starting Glance feed dashboard server...
жов 15 13:25:26 akane q50pd6wppmbs9289l45c3zaswjv4669y-glance-start-pre[894]: install: invalid user 'glance'
жов 15 13:25:26 akane systemd[1]: glance.service: Control process exited, code=exited, status=1/FAILURE
жов 15 13:25:26 akane systemd[1]: glance.service: Failed with result 'exit-code'.
жов 15 13:25:26 akane systemd[1]: Failed to start Glance feed dashboard server.
```
