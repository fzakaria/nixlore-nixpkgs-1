From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `<command> | systemd-cat` with `systemd-cat <command>`
Date: Tue, 07 Nov 2023 18:28:32 +0000
Message-ID: <266093.c1799461282@nixpkgs.nixlore.dev>
In-Reply-To: <266093@nixpkgs.nixlore.dev>
References: <266093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266093#issuecomment-1799461282
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Hadoop tests pass
- iscsi test is broken on master, see https://github.com/NixOS/nixpkgs/pull/263417 for possible fix
- Castopod and Vaultwarden tests use Selenium, which is broken on master, but pass on staging-next.
