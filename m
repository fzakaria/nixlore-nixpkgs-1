From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-azure-dcap-client: fix `gcc-13` build failure
Date: Sun, 11 Feb 2024 17:16:00 +0000
Message-ID: <287891.c1937813303@nixpkgs.nixlore.dev>
In-Reply-To: <287891@nixpkgs.nixlore.dev>
References: <287891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287891#issuecomment-1937813303
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah,the test did build two things:

```
  /nix/store/sr0wrbjnwbyq465g3qfwcvm71afiqjxw-azure-dcap-client-1.12.1.drv
  /nix/store/vdv0bs6inxgd8yik1q70spsbji42d6ks-azure-dcap-client-1.12.1.drv
```

Somehow one of them did not apply patches. Switching to draft until figure it out.
