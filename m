From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.4.0 -> 2.5.1
Date: Sat, 10 May 2025 03:32:54 +0000
Message-ID: <404786.c2868298490@nixpkgs.nixlore.dev>
In-Reply-To: <404786@nixpkgs.nixlore.dev>
References: <404786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404786#issuecomment-2868298490
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me 👍 

```
❯ curl -s localhost:19999/api/v1/info | jq -r '.version'    
v2.5.1
```

Thanks!
