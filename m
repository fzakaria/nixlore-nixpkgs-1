From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: Change phpOptions to structural options
Date: Sun, 05 Apr 2026 09:59:32 +0000
Message-ID: <318740.c4188635873@nixpkgs.nixlore.dev>
In-Reply-To: <318740@nixpkgs.nixlore.dev>
References: <318740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318740#issuecomment-4188635873
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

has no test

- postfixadmin
- agorakit
- flarum
- movim (does not work with nixosTests.movim)
- nextcloud (does not work with nixosTests.nextcloud)
- pixelfed (does not work with nixosTests.pixelfed)
- zabbix

test succeeds

- roundcube
- icingaweb2
- bookstack
- davis
- firefly-iii
- firefly-iii-data-importer
- matomo
- moodle
- privatebin
- speedtest-tracker

test fails

- zoneminder
- librenms
- dokuwiki
- monica
- part-db
- php.*

not yet tested

- castopod
