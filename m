From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Yewtube needs httpx less than 0.28
Date: Mon, 07 Apr 2025 14:42:51 +0000
Message-ID: <396811.c2783588055@nixpkgs.nixlore.dev>
In-Reply-To: <396811@nixpkgs.nixlore.dev>
References: <396811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396811#issuecomment-2783588055
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can do everything within this PR.

@drupol I just saw your message, I have already started a new branch, my apologies.

Seems like the patch for `youtube-search-python` needs additional changes, I got this while testing with `yewtube`:

```console
post() got an unexpected keyword argument 'mounts'
```

I am looking into it.
