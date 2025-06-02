From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitbutler (0.14.13) (macos)
Date: Mon, 02 Jun 2025 17:51:04 +0000
Message-ID: <394068.c2931790565@nixpkgs.nixlore.dev>
In-Reply-To: <394068@nixpkgs.nixlore.dev>
References: <394068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394068#issuecomment-2931790565
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ command ls -la (readlink -f /etc/nix/MyCompanyRootCertificateCombined.pem)
-rw-r--r--  1 frath  staff  248523 Oct 18  2024 /Users/frath/.local/share/company-tool-certs/MyCompanyRootCertificateCombined.pem
```

and

```
❯ command ls -la /etc/nix/MyCompanyRootCertificateCombined.pem
lrwxr-xr-x  1 root  wheel  85 Oct 18  2024 /etc/nix/MyCompanyRootCertificateCombined.pem -> /Users/frath/.local/share/company-tool-certs/MyCompanyRootCertificateCombined.pem
```

Looks like it should be readable by everybody? Or am I missing some well-known thing about unix permissions again, which is very probable? 😄
