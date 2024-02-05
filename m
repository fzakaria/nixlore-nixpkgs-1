From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sgx-sdk: 2.21 -> 2.23
Date: Mon, 05 Feb 2024 06:30:27 +0000
Message-ID: <283405.c1926312609@nixpkgs.nixlore.dev>
In-Reply-To: <283405@nixpkgs.nixlore.dev>
References: <283405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283405#issuecomment-1926312609
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```shell
> $ nix run .#sgx-ssl.tests.HW
> ```

What is required to run the sgx-ssl hardware tests? I have the out-of-tree sgx driver installed, on an SGX -capable machine, and get the following error:

```shell
$ nix run .#sgx-ssl.tests.HW
token_path: /home/sylvain/enclave.token
Error: Unexpected error occurred.
```
