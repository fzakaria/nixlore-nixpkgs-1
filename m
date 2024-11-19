From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go9p: init at 0.25.0
Date: Tue, 19 Nov 2024 16:11:00 +0000
Message-ID: <357312.r2445948892@nixpkgs.nixlore.dev>
In-Reply-To: <357312@nixpkgs.nixlore.dev>
References: <357312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357312#pullrequestreview-2445948892
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build on aarch64-darwin

```
-bash-5.2$ nix-build -A go9p
/nix/store/gar3x974jwsa4csbyfn0cammdyla6dnw-go9p-0.25.0
-bash-5.2$ ./result/bin/9cert -h
Usage of ./result/bin/9cert:
  -authority string
        The authority file to use. One will be generated if not present.
  -certfile string
        The PEM-encoded certificate and private key for a server or client
  -user string
        The username associated with the certificate. This will allow someone with this certificate to login as this user.
```

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
