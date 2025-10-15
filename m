From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/glance: glance-start-pre: install: invalid user 'glance'
Date: Wed, 15 Oct 2025 10:46:04 +0000
Message-ID: <409348.c3405814073@nixpkgs.nixlore.dev>
In-Reply-To: <409348@nixpkgs.nixlore.dev>
References: <409348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409348#issuecomment-3405814073
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround to this issue is manually restarting the service after you observe the error:
```bash
sudo systemctl restart glance
```
cc @misuzu
