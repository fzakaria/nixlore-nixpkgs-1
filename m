From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_oc: add driver runpath hook
Date: Thu, 06 Feb 2025 15:21:40 +0000
Message-ID: <377684.c2640126571@nixpkgs.nixlore.dev>
In-Reply-To: <377684@nixpkgs.nixlore.dev>
References: <377684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377684#issuecomment-2640126571
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this and it works.

```
nvidia_oc set --index 0 --power-limit 440000 --freq-offset 400 --min-clock 0 --max-clock 1800
Successfully set GPU parameters.
```
