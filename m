From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: fix pure eval by setting system to null
Date: Mon, 05 May 2025 06:36:35 +0000
Message-ID: <404284.c2850042380@nixpkgs.nixlore.dev>
In-Reply-To: <404284@nixpkgs.nixlore.dev>
References: <404284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404284#issuecomment-2850042380
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignore my comment, I just saw:

```
  # !!! system can be set modularly, would be nice to remove,
  #     however, removing or changing this default is too much
  #     of a breaking change. To set it modularly, pass `null`.
```
