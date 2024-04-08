From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: Don't search for config when using list-generations
Date: Mon, 08 Apr 2024 15:21:58 +0000
Message-ID: <302267.c2043042593@nixpkgs.nixlore.dev>
In-Reply-To: <302267@nixpkgs.nixlore.dev>
References: <302267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302267#issuecomment-2043042593
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. I think I got it, the command to run is:

```
nixos-rebuild --flake ~/path/to/my/non-standard/nixos-configs/\# list-generations
```
