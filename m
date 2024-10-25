From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitab registry: always using port 5000, ignoring the service config port
Date: Fri, 25 Oct 2024 22:39:35 +0000
Message-ID: <350428.c2438974595@nixpkgs.nixlore.dev>
In-Reply-To: <350428@nixpkgs.nixlore.dev>
References: <350428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350428#issuecomment-2438974595
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No because I use nginx as a proxy, but in the "steps to reproduce" I run the queries directly from the host:

```sh
$ curl -I http://localhost:4567
curl: (7) Failed to connect to localhost port 4567 after 0 ms: Couldn't connect to server

$ curl -I http://localhost:5000
HTTP/1.1 200 OK
```
