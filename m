From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: fix version
Date: Fri, 15 Mar 2024 12:15:12 +0000
Message-ID: <296121.c1999542149@nixpkgs.nixlore.dev>
In-Reply-To: <296121@nixpkgs.nixlore.dev>
References: <296121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296121#issuecomment-1999542149
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer a format like returned by git describe:

```
$ git describe --tags
v1.1.0-rc.16-5-g4c88d6b27
```

'unstable' just seems wrong in this case
