From: "Richienb" <Richienb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playit: init at 0.15.26
Date: Fri, 17 Jan 2025 06:29:41 +0000
Message-ID: <294103.c2597529898@nixpkgs.nixlore.dev>
In-Reply-To: <294103@nixpkgs.nixlore.dev>
References: <294103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294103#issuecomment-2597529898
X-GitHub-Login: Richienb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we also alias `playit` to be `playit-cli` for convenience?

```nix
	postInstall = ''
		ln -s $out/bin/playit-cli $out/bin/playit
	'';
```
