From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: backblaze-b2
Date: Sun, 24 Mar 2024 19:31:41 +0000
Message-ID: <298601.c2016916050@nixpkgs.nixlore.dev>
In-Reply-To: <298601@nixpkgs.nixlore.dev>
References: <298601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298601#issuecomment-2016916050
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

till then you can do 
```
  doCheck = false;
  doInstallCheck = false;
```
