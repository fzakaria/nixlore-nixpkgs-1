From: "VanDoge" <VanDoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcloud high data usage while idle
Date: Mon, 15 Jul 2024 09:46:38 +0000
Message-ID: <318494.c2228100946@nixpkgs.nixlore.dev>
In-Reply-To: <318494@nixpkgs.nixlore.dev>
References: <318494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318494#issuecomment-2228100946
X-GitHub-Login: VanDoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, sorry for late answer, notification got lost - to be fair, I'm not sure what can be causing this behavior; the Nix version doesn't do any fancy things (it just unpacks the archive and prepares it for Nix to consume), we don't add any changes to the source code etc.
> 
> Is it still happening to you after this couple of weeks?

the issue seam to be file indexing fixed it by exempt */pclaoud from indexing
