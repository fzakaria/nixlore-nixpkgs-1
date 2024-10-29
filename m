From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golem: init at 1.0.26
Date: Tue, 29 Oct 2024 20:54:59 +0000
Message-ID: <344289.c2445312583@nixpkgs.nixlore.dev>
In-Reply-To: <344289@nixpkgs.nixlore.dev>
References: <344289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344289#issuecomment-2445312583
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it looks like the version check is not working:
```
Did not find version 1.0.23 in the output of the command /nix/store/0y18mpa76j3icb51g77pgw8cn51w36x5-golem-1.0.23/bin>
golem-cli 0.0.0
```

Can you check how we could provide the version to the building process ?
