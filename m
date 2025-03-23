From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zabbix50: 5.0.41 -> 5.0.46, fix the build with GCC14
Date: Sun, 23 Mar 2025 16:26:32 +0000
Message-ID: <391050.c2746298464@nixpkgs.nixlore.dev>
In-Reply-To: <391050@nixpkgs.nixlore.dev>
References: <391050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391050#issuecomment-2746298464
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 391050`

Logs: https://github.com/petrzjunior/nixpkgs-review-gha/actions/runs/14020744731

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- zabbix.server (zabbix.server-pgsql, zabbix60.server, zabbix60.server-pgsql)
- zabbix.server-mysql (zabbix60.server-mysql)
- zabbix50.agent
- zabbix50.agent2
- zabbix50.proxy-mysql
- zabbix50.proxy-pgsql
- zabbix50.proxy-sqlite
- zabbix50.server (zabbix50.server-pgsql)
- zabbix50.server-mysql
- zabbix50.web
- zabbix64.server (zabbix64.server-pgsql)
- zabbix64.server-mysql
- zabbix70.server (zabbix70.server-pgsql)
- zabbix70.server-mysql

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- zabbix.server (zabbix.server-pgsql, zabbix60.server, zabbix60.server-pgsql)
- zabbix.server-mysql (zabbix60.server-mysql)
- zabbix50.agent
- zabbix50.agent2
- zabbix50.proxy-mysql
- zabbix50.proxy-pgsql
- zabbix50.proxy-sqlite
- zabbix50.server (zabbix50.server-pgsql)
- zabbix50.server-mysql
- zabbix50.web
- zabbix64.server (zabbix64.server-pgsql)
- zabbix64.server-mysql
- zabbix70.server (zabbix70.server-pgsql)
- zabbix70.server-mysql

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- zabbix50.agent2

  :white_check_mark: 1 package built:

- zabbix50.agent

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- zabbix50.agent2

  :white_check_mark: 1 package built:

- zabbix50.agent
