From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] Remaining OpenSSL 1.1 dependents
Date: Tue, 19 Dec 2023 02:41:40 +0000
Message-ID: <269713.c1862013171@nixpkgs.nixlore.dev>
In-Reply-To: <269713@nixpkgs.nixlore.dev>
References: <269713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269713#issuecomment-1862013171
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wkhtmltopdf-bin does not seem to depend on `openssl_1_1` as far as I can tell (unless I am missing something?)

```
libssl.so.1.1 wanted by /nix/store/qkkgc8yjxb6bz13i9mhxv8vfnn26srg8-wkhtmltopdf-bin-0.12.6-3/bin/wkhtmltopdf
```

EDIT: we should remove wkhtmltopdf soon anyways
