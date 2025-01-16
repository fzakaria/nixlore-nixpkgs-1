From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencloud: init at 0.0.1; nixos/vencloud: init
Date: Thu, 16 Jan 2025 20:01:27 +0000
Message-ID: <374132.c2596786198@nixpkgs.nixlore.dev>
In-Reply-To: <374132@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132#issuecomment-2596786198
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Idk what the issue with NixOS manual build can anyone tell me? 

You'll need to update `nixos/doc/manual/redirects.json` with something like the following

```json
{
  "module-services-vencloud": [
    "index.html#module-services-vencloud"
  ],
  "module-services-vencloud-basic-usage": [
    "index.html#module-services-vencloud-basic-usage"
  ]
}
```
