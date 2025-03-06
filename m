From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logrotate: allow access to unix socket
Date: Thu, 06 Mar 2025 07:46:44 +0000
Message-ID: <387522.c2703063206@nixpkgs.nixlore.dev>
In-Reply-To: <387522@nixpkgs.nixlore.dev>
References: <387522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387522#issuecomment-2703063206
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed this error:
```
logrotate[19441]: Failed to connect to bus: Address family not supported by protocol
logrotate[19439]: error: error running shared postrotate script for '"/var/log/sshd/auth.log"'
logrotate[19442]: [123B blob data]
logrotate[19442]: error: 'Can't create UNIX socket (97)'
logrotate[19439]: error: error running shared postrotate script for '"/var/data/db/logs/mysql_error.log"
logrotate[19439]: "/var/data/db/logs/mysql_slow.log"'
```
