From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfannots: init at 0.4
Date: Sun, 18 Feb 2024 22:00:28 +0000
Message-ID: <289632.c1951458007@nixpkgs.nixlore.dev>
In-Reply-To: <289632@nixpkgs.nixlore.dev>
References: <289632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289632#issuecomment-1951458007
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>what comes next? Will this turn up in the nix package search? 

After it is merged, it will be available in a couple of days in the unstable channel

>is there a way to try it out before then?

Yes, you can run it with:
```
nix run github:NixOS/nixpkgs/refs/pull/289632/head#pdfannots /path/to/your/file.pdf
```
