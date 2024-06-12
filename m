From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.pdftotext
Date: Wed, 12 Jun 2024 22:47:44 +0000
Message-ID: <319365.c2164021266@nixpkgs.nixlore.dev>
In-Reply-To: <319365@nixpkgs.nixlore.dev>
References: <319365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319365#issuecomment-2164021266
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks :+1:

I've added the following flags:

```
  configureFlags = [ "--verbose" ];
  buildFlags = [ "--verbose=3" ];
```

I've added the output log as an attachment (it's too large for inline):

[build.log](https://github.com/user-attachments/files/15811695/build.log)
