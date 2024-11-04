From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbox: 3.7.8 -> 4.1.3
Date: Mon, 04 Nov 2024 20:17:21 +0000
Message-ID: <331750.c2455620019@nixpkgs.nixlore.dev>
In-Reply-To: <331750@nixpkgs.nixlore.dev>
References: <331750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331750#issuecomment-2455620019
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felbinger Okay, I think I found the issue, and I'll open a fix tomorrow. In the meantime you can run:

```bash
rm -rf /var/lib/netbox/static
netbox-manage collectstatic
```

and hard refresh / clear the cache of the page in your browser.
