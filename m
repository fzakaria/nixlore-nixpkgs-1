From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use ISO from Archive.org for ut1999 instead of buying GOG release
Date: Mon, 27 Jan 2025 15:07:43 +0000
Message-ID: <366387.c2616014957@nixpkgs.nixlore.dev>
In-Reply-To: <366387@nixpkgs.nixlore.dev>
References: <366387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366387#issuecomment-2616014957
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review pr 366387 --systems x86_64-darwin --checkout commit` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 366387 --checkout commit`

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- ut1999

Hm, that is less useful than I thought. It does Build on x86-darwin, but when trying to start it errors out with this error:

https://github.com/user-attachments/assets/a5810630-b596-4803-a998-08c8de2500dc

After pressing ok UT exits.
