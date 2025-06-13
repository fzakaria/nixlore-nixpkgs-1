From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: 4.6.1 -> 4.7
Date: Fri, 13 Jun 2025 17:31:06 +0000
Message-ID: <416005.c2971059703@nixpkgs.nixlore.dev>
In-Reply-To: <416005@nixpkgs.nixlore.dev>
References: <416005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416005#issuecomment-2971059703
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the NixOS test now seems to fail:

```
machine # [   12.898556] chronyd[1131]: Fatal error : pthread_create() failed
```
