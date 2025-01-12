From: "OliverJAsh" <OliverJAsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `curl` to retrieve a HTTPS url that requires a self-signed certificate fails on macOS
Date: Sun, 12 Jan 2025 11:36:16 +0000
Message-ID: <337982.c2585697570@nixpkgs.nixlore.dev>
In-Reply-To: <337982@nixpkgs.nixlore.dev>
References: <337982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337982#issuecomment-2585697570
X-GitHub-Login: OliverJAsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it helps: I have exactly the same issue except the error message is different:

```console
$ curl "https://unsplash.localhost"
curl: (35) TLS connect error: error:80000002:system library::No such file or directory
```
