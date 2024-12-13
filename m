From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] technititum-dns-server: 13.2 -> 13.2.2
Date: Fri, 13 Dec 2024 19:26:24 +0000
Message-ID: <363529.c2542106420@nixpkgs.nixlore.dev>
In-Reply-To: <363529@nixpkgs.nixlore.dev>
References: <363529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363529#issuecomment-2542106420
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thank you for your review! I've applied all changes, but now the build is failing. Perhaps because of
```
inherit (technitium-dns-server) version;
```
? 

Any suggestions what to edit/add, please?
