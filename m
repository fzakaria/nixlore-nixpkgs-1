From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_invidious:_error_message_advises_to_set_`services.invidious?= =?utf-8?q?.database.user`_which_doesn=E2=80=99t_exist?=
Date: Wed, 03 Jan 2024 15:07:16 +0000
Message-ID: <278480.c1875520021@nixpkgs.nixlore.dev>
In-Reply-To: <278480@nixpkgs.nixlore.dev>
References: <278480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278480#issuecomment-1875520021
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you show us the output of 

```
❯ doas -u postgres env psql --user=postgres --dbname=invidious
psql (14.10)
Type "help" for help.

invidious=# \dt
              List of relations
 Schema |      Name       | Type  |   Owner   
--------+-----------------+-------+-----------
 public | channel_videos  | table | invidious
 public | channels        | table | invidious
 public | nonces          | table | invidious
 public | playlist_videos | table | invidious
 public | playlists       | table | invidious
 public | session_ids     | table | invidious
 public | users           | table | invidious
 public | videos          | table | invidious
(8 rows)
```
