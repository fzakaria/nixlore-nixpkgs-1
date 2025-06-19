From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Migrate rev -> tag batch 1
Date: Thu, 19 Jun 2025 18:56:48 +0000
Message-ID: <418147.c2988915087@nixpkgs.nixlore.dev>
In-Reply-To: <418147@nixpkgs.nixlore.dev>
References: <418147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418147#issuecomment-2988915087
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please make your point? I still don't get it.

Why would you prefer:

```nix
rev = version;
```

over

```nix
tag = version;
```

?
