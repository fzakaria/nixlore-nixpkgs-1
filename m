From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Tue, 23 Jan 2024 23:30:52 +0000
Message-ID: <282912.c1907088419@nixpkgs.nixlore.dev>
In-Reply-To: <282912@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#issuecomment-1907088419
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did 2.1 run on darwin?

Yes, works fine:

```console
$ sw_vers
ProductName:            macOS
ProductVersion:         14.2.1
BuildVersion:           23C71
$ DB_NAME=./hc.sqlite STATIC_ROOT=./result/opt/healthchecks/static ./result/opt/healthchecks/manage.py runserver
Watching for file changes with StatReloader
Performing system checks...

System check identified no issues (0 silenced).
January 23, 2024 - 23:30:17
Django version 4.2.7, using settings 'hc.settings'
Starting development server at http://127.0.0.1:8000/
Quit the server with CONTROL-C.
```
