From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ngx: 2.15.3 -> 2.16.1
Date: Wed, 21 May 2025 14:04:03 +0000
Message-ID: <408942.c2898092454@nixpkgs.nixlore.dev>
In-Reply-To: <408942@nixpkgs.nixlore.dev>
References: <408942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408942#issuecomment-2898092454
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran again locally and it passed. ~Still, I'll apply @SuperSandro2000's suggestion.~ EDIT: See below.

For the record, a successful run didn't have logs timestamped after 60 seconds so this limit should be enough.

```log
postgres # [   54.301844] paperless-web-start[1680]: [INFO] Spawning worker-1 with PID: 1707
```
