From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyopengltk: init at 0.0.4
Date: Wed, 21 Aug 2024 19:18:24 +0000
Message-ID: <336360.c2302840695@nixpkgs.nixlore.dev>
In-Reply-To: <336360@nixpkgs.nixlore.dev>
References: <336360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336360#issuecomment-2302840695
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A python3Packages.pyopengltk.passthru.tests
/nix/store/lxgj4j0lz9dy0m8j229frqr3r5gk5ann-cube
$ result/bin/cube
```

![image](https://github.com/user-attachments/assets/c7e0103c-2b8c-478d-be7b-62bc6e65a7b2)
