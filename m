From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zipline: 3.7.13 -> 4.0.0
Date: Wed, 19 Feb 2025 22:31:32 +0000
Message-ID: <382884.c2669908699@nixpkgs.nixlore.dev>
In-Reply-To: <382884@nixpkgs.nixlore.dev>
References: <382884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382884#issuecomment-2669908699
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try your PR, somehow zipline fails with the following logs:
````
files systemd[1]: Started zipline.service.
files zipline[673]: [2025-02-19T23:28:41 INFO   db] connecting to database postgresql://zipline@localhost/zipline?host=/run/postgresql
files zipline[673]: [2025-02-19T23:28:47 INFO   server] starting zipline mode="production" version="4.0.0" argv=[]
files zipline[673]: [2025-02-19T23:28:48 INFO   server] reading settings...
files systemd[1]: zipline.service: Main process exited, code=killed, status=4/ILL
files systemd[1]: zipline.service: Failed with result 'signal'.
```
