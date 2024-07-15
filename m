From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] incus: 6.2.0 -> 6.3.0
Date: Mon, 15 Jul 2024 03:49:36 +0000
Message-ID: <326620.c2227656240@nixpkgs.nixlore.dev>
In-Reply-To: <326620@nixpkgs.nixlore.dev>
References: <326620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326620#issuecomment-2227656240
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
❯ incus launch docker:nginx mynginx --ephemeral
Launching mynginx

❯ xh 10.0.100.3
HTTP/1.1 200 OK
Accept-Ranges: bytes
Connection: keep-alive
Content-Length: 615
Content-Type: text/html
Date: Mon, 15 Jul 2024 03:49:06 GMT
Etag: "6655da96-267"
Last-Modified: Tue, 28 May 2024 13:22:30 GMT
Server: nginx/1.27.0

<!DOCTYPE html>
<html>
<head>
<title>Welcome to nginx!</title>
```
