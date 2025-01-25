From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uq: remove
Date: Sat, 25 Jan 2025 16:07:31 +0000
Message-ID: <376674.r2574041914@nixpkgs.nixlore.dev>
In-Reply-To: <376674@nixpkgs.nixlore.dev>
References: <376674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376674#pullrequestreview-2574041914
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! For reference, this is a nice replacement:

```sh
uq(){
	awk '!seen[$0]++'
}
```

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
