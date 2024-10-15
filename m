From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `build-composefs-dump.py` permission denied
Date: Tue, 15 Oct 2024 14:51:37 +0000
Message-ID: <348650.c2414158748@nixpkgs.nixlore.dev>
In-Reply-To: <348650@nixpkgs.nixlore.dev>
References: <348650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348650#issuecomment-2414158748
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That may not caused by `etc overlay` part, I found the permission inconsistent in store, which

```
.rwxr-----  135k root  1 Jan  1970   systems
```
should be 555, verified by another machine with the same path.
