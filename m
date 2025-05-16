From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chickenPackages.chickenEggs: meta.homepage is unreachable
Date: Fri, 16 May 2025 15:20:17 +0000
Message-ID: <407648.c2887030441@nixpkgs.nixlore.dev>
In-Reply-To: <407648@nixpkgs.nixlore.dev>
References: <407648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407648#issuecomment-2887030441
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for noticing. I would suggest the new template should be:

```nix
 meta.homepage = "https://wiki.call-cc.org/eggref/5/${pname}"; 
```

Example: https://wiki.call-cc.org/eggref/5/ssax

Any other suggestions?
