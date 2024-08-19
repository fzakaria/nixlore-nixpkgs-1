From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbtemulator: 1.22.0 -> 1.29.0
Date: Mon, 19 Aug 2024 11:48:19 +0000
Message-ID: <335699.c2296383033@nixpkgs.nixlore.dev>
In-Reply-To: <335699@nixpkgs.nixlore.dev>
References: <335699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335699#issuecomment-2296383033
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built on `x86_64-linux` and confirmed it now contains https://github.com/googleapis/google-cloud-go/pull/9665:

```
result/bin/cbtemulator --help
Usage of result/bin/cbtemulator:
  -address string
    	address:port number or unix socket path to listen on. Has priority over host/port
  -host string
    	the address to bind to on the local machine (default "localhost")
  -port int
    	the port number to bind to on the local machine (default 9000)
```

Thanks for the PR!
