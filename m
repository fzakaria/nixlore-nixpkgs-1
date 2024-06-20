From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: 1.4.287 -> 1.5.634
Date: Thu, 20 Jun 2024 09:52:08 +0000
Message-ID: <298758.c2180276114@nixpkgs.nixlore.dev>
In-Reply-To: <298758@nixpkgs.nixlore.dev>
References: <298758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298758#issuecomment-2180276114
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is related, but I hit this today after I updated nixpkgs:
```
mumble-server[3085960]: <W>2024-06-20 18:46:05.086 ServerDB: Opened SQLite database /var/lib/murmur/murmur.sqlite
mumble-server[3085960]: <W>2024-06-20 18:46:05.087 ServerDB: Using SQLite's default rollback journal.
mumble-server[3085960]: <W>2024-06-20 18:46:05.090 Renaming old tables...
mumble-server[3085960]: <W>2024-06-20 18:46:05.108 Generating new tables...
mumble-server[3085960]: <W>2024-06-20 18:46:05.484 Importing old data...
mumble-server[3085960]: <F>2024-06-20 18:46:05.504 SQL Error [INSERT INTO `slog` (`server_id`, `msg`, `msgtime`) SELECT `server_id`, `msg`, `msgtime` FROM `slog_old_1718876765`]: unable to open database file Unable to fetch row
systemd[1]: murmur.service: Main process exited, code=exited, status=1/FAILURE
```
